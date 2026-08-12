module AXI4_Lite_Master_Interface #(
    parameter ADDRESS_WIDTH = 32,
    parameter DATA_BUS_WIDTH = 32
)(
    input   [ADDRESS_WIDTH-1:0]         Target_Address_In,
    input   [DATA_BUS_WIDTH-1:0]         Data_In,

    input                               Start_Read,

    input                               Start_Write,
    //output   [DATA_BUS_WIDTH-1:0]       Data_Out;


    
//Global Signals
    input                                   ACLK, ARESETN,

//Read Address Channel
    output reg  [ADDRESS_WIDTH-1:0]         M_ARADDR,
    output reg  [3:0]                       M_ARCACHE,
    output reg  [2:0]                       M_ARPROT,
    output reg                              M_ARVALID,
    input                                   S_ARREADY,

//Read Data Channel
    input   [DATA_BUS_WIDTH-1:0]            S_RDATA,                     
    input        [1:0]                      S_RRESP,
    input                                   S_RVALID,
    output reg                              M_RREADY,

    output reg  [DATA_BUS_WIDTH-1:0]        M_RDATA,

//Write Address Channel
    output reg   [ADDRESS_WIDTH-1:0]        M_AWADDR,
    output reg  [3:0]                       M_AWCACHE,
    output reg  [2:0]                       M_AWPROT,
    output reg                              M_AWVALID,
    input                                   S_AWREADY,
             
//Write Data Channel
    output reg  [DATA_BUS_WIDTH-1:0]        M_WDATA,
    output reg          [3:0]               M_WSTRB,
    output reg                              M_WVALID,
    input                                   S_WREADY,

//Write Response Channel
    input            [1:0]                  S_BRESP,
    input                                   S_BVALID,
    output reg                              M_BREADY
);


typedef enum reg [2:0] {
    IDLE_STATE      =   3'b000,
    READ_ADDRESS    =   3'b001,
    READ_DATA       =   3'b010,
    WRITE_ADDR_DATA   =   3'b011,
    WRITE_RESPONSE      =   3'b100
}   State;


State M_Current_State, M_Next_State;

reg     [7:0]   Timeout_counter; 

reg     [7:0]   Next_Count;

reg             Start_Timeout_counter, Timeout; 


assign  M_ARCACHE = 4'b0011;
assign  M_ARPROT = 3'b000;


assign  M_AWCACHE = 4'b0011;
assign  M_AWPROT = 3'b000;

assign  M_WSTRB = 4'b1111;





//******************* Register inputs *******************

    reg   [ADDRESS_WIDTH-1:0]         Target_Address_In_Reg;
    reg   [ADDRESS_WIDTH-1:0]         Data_In_Reg;


always @(posedge ACLK or negedge ARESETN) begin

    if (!ARESETN) begin
            Target_Address_In_Reg <= 32'b0;
            Data_In_Reg <= 32'b0;
    end
    else begin
        if (Start_Read || Start_Write) begin
            Target_Address_In_Reg <= Target_Address_In;
            Data_In_Reg <= Data_In;
        end
    end
end


assign M_ARADDR = Target_Address_In_Reg;
assign M_AWADDR = Target_Address_In_Reg;
//******************* Watchdog *******************
always @(posedge ACLK or negedge ARESETN) begin

    if (!ARESETN) begin
        Timeout_counter <= 8'b0;
    end
    else begin
        Timeout_counter <= Next_Count;
    end
end


assign Start_Timeout_counter =  (M_Current_State == READ_ADDRESS)    || 
                                (M_Current_State == WRITE_ADDR_DATA) ||
                                (M_Current_State == READ_DATA) ||
                                (M_Current_State == WRITE_RESPONSE);

assign Timeout = (Timeout_counter == 8'hfe);
always @(*) begin 

    if (Start_Timeout_counter) begin
        Next_Count = Timeout_counter + 1'b1;
    end
    else 
        Next_Count = 8'b0;

end



//******************* Current State output *******************
always @(posedge ACLK or negedge ARESETN) begin

    if (!ARESETN) begin
        M_Current_State <= IDLE_STATE;
    end
    else begin
        M_Current_State <= M_Next_State;
    end
end


//******************* Next State output *******************
always @(*) begin

    M_Next_State = IDLE_STATE;

    case (M_Current_State)

    IDLE_STATE: begin
        case({Start_Read,Start_Write})
            2'b01: M_Next_State = WRITE_ADDR_DATA;
            2'b10: M_Next_State = READ_ADDRESS;
            default: M_Next_State = IDLE_STATE;
        endcase
    end

//******************* Read Address Channel *******************
    READ_ADDRESS: begin
        case({S_ARREADY,Timeout})
        2'b00: M_Next_State = READ_ADDRESS;
        2'b10: M_Next_State = READ_DATA;
        default: M_Next_State = IDLE_STATE;
        endcase
    end

//******************* Read Data Channel *******************
    READ_DATA: begin
        if (M_RREADY && S_RVALID)
            M_Next_State = IDLE_STATE;
        else
            M_Next_State = READ_DATA;
    end

//******************* Write Address Channel *******************
    WRITE_ADDR_DATA: begin 
        case({S_AWREADY,Timeout})
        2'b00: M_Next_State = WRITE_ADDR_DATA;
        2'b10: M_Next_State = WRITE_RESPONSE;
        default: M_Next_State = IDLE_STATE;
        endcase
    end

//******************* Write Data Channel *******************
    WRITE_RESPONSE: begin
        if (!S_BVALID && !Timeout)
            M_Next_State = WRITE_RESPONSE;
        else
            M_Next_State = IDLE_STATE;
        end

    

    default: M_Next_State = IDLE_STATE;
    endcase
end


//*******************  Outputs output *******************
always @(*) begin
//Read Address Channel
    //M_ARCACHE = 1'b0;
    //M_ARPROT = 1'b0;
    M_ARVALID = 1'b0;
//Read Data Channel
    M_RREADY = 1'b0;
//Write Address Channel 
    //M_AWCACHE = 1'b0; 
    //M_AWPROT = 1'b0; 
    M_AWVALID= 1'b0;
//Write Data Channel
    //M_WSTRB = 1'b0; 
    M_WVALID = 1'b0; 
//Write Response Channel
    M_BREADY = 1'b0;


    case (M_Current_State)

    IDLE_STATE: begin
    end

//******************* Read Address Channel *******************
    READ_ADDRESS: begin
        M_ARVALID = 1'b1;
        M_RREADY = 1'b1;
    end

//******************* Read Data Channel *******************
    READ_DATA: begin
        M_ARVALID = 1'b1;
        M_RREADY  = 1'b1;
    end

//******************* Write Address Channel *******************
    WRITE_ADDR_DATA: begin 
        
        
        M_AWVALID= 1'b1;
        M_WVALID = 1'b1; 
        M_BREADY = 1'b1;
    end

//******************* Write Data Channel *******************
    WRITE_RESPONSE: begin
        M_BREADY = 1'b1;
        M_WVALID = 1'b1; 
        M_AWVALID= 1'b1;
    end
    endcase
end


//******************* Read Data Channel M_RDATA *******************
always @(posedge ACLK or negedge ARESETN) begin

    if (!ARESETN) begin
        M_RDATA <= 32'b0;
        M_WDATA <= 32'b0;
    end
    else begin
        if (M_Current_State == READ_DATA)
            M_RDATA <= S_RDATA;

        if (M_Current_State == WRITE_ADDR_DATA)
            M_WDATA <= Data_In_Reg  ; 
    end
end
endmodule

