module AXI4_Lite_Slave_Interface #(
    parameter ADDRESS_WIDTH = 32,
    parameter DATA_BUS_WIDTH = 32
)(
 
//Global Signals
    input                               ACLK, ARESETN,

//Read Address Channel
    input   [ADDRESS_WIDTH-1:0]          M_ARADDR,
    input   [3:0]                        M_ARCACHE,
    input   [2:0]                        M_ARPROT,
    input                                M_ARVALID,
    output reg                           S_ARREADY,

//Read Data Channel
    output reg  [DATA_BUS_WIDTH-1:0]     S_RDATA,                       
    output reg       [1:0]               S_RRESP,
    output reg                           S_RVALID,
    input                                M_RREADY,

//Write Address Channel
    input   [ADDRESS_WIDTH-1:0]          M_AWADDR,
    input   [3:0]                        M_AWCACHE,
    input   [2:0]                        M_AWPROT,
    input                                M_AWVALID,
    output reg                           S_AWREADY,

//Write Data Channel
    input   [DATA_BUS_WIDTH-1:0]         M_WDATA,
    input           [3:0]                M_WSTRB,
    input                                M_WVALID,
    output reg                           S_WREADY,

//Write Response Channel
    output reg           [1:0]           S_BRESP,
    output reg                           S_BVALID,
    input                                M_BREADY
);

reg [DATA_BUS_WIDTH-1:0]   MEM     [(2**ADDRESS_WIDTH)-1:0];



typedef enum reg [2:0] {
    IDLE_STATE      =   3'b000,
    READ_ADDRESS    =   3'b001,
    READ_DATA       =   3'b010,
    WRITE_ADDR_DATA =   3'b011,
    WRITE_RESPONSE  =   3'b100
}   State;


State S_Current_State, S_Next_State;

integer i;       

 assign S_RDATA = MEM [M_ARADDR];

//******************* Current State logic *******************
always @(posedge ACLK or negedge ARESETN) begin

    if (!ARESETN) begin
        S_Current_State <= IDLE_STATE;
    end
    else begin
        S_Current_State <= S_Next_State;
    end
end


//******************* Next State logic *******************
always @(*) begin

    S_Next_State = IDLE_STATE;

    case (S_Current_State)

    IDLE_STATE: begin
        case({M_ARVALID,M_AWVALID})
            2'b01: S_Next_State = WRITE_ADDR_DATA;
            2'b10: S_Next_State = READ_ADDRESS;
            default: S_Next_State = IDLE_STATE;
        endcase
    end

//******************* Read Address Channel *******************
    READ_ADDRESS: begin
        if (M_ARVALID)
            S_Next_State = READ_DATA;
        else
            S_Next_State = IDLE_STATE;
    end

//******************* Read Data Channel *******************
    READ_DATA: begin
        if (M_RREADY)
            S_Next_State = IDLE_STATE;
        else
            S_Next_State = READ_DATA;
    end

//******************* Write Address Channel *******************
    WRITE_ADDR_DATA: begin 
        if (M_AWVALID)
            S_Next_State = WRITE_RESPONSE;
        else
            S_Next_State = IDLE_STATE;
    end

//******************* Write Data Channel *******************
    WRITE_RESPONSE: begin
        S_Next_State = IDLE_STATE;
        end
    
    default: S_Next_State = IDLE_STATE;
    endcase
end


//*******************  inps logic *******************
always @(*) begin
//Read Address Channel
    S_ARREADY = 1'b0;
//Read Data Channel
    S_RRESP = 2'b0;
    S_RVALID = 1'b0;
//Write Address Channel
    S_AWREADY = 1'b0;
//Write Response Channel
    S_WREADY = 1'b0;
    S_BRESP = 2'b0;
    S_BVALID = 1'b0;

    


    case (S_Current_State)

    IDLE_STATE: begin
        S_ARREADY = 1'b1;
        S_AWREADY = 1'b1;
    end

//******************* Read Address Channel *******************
    READ_ADDRESS: begin
       S_ARREADY = 1'b1;
    end

//******************* Read Data Channel *******************
    READ_DATA: begin
        
        S_RVALID = 1'b1;
    end

//******************* Write Address Channel *******************
    WRITE_ADDR_DATA: begin 
        S_AWREADY = 1'b1;
    end

//******************* Write Data Channel *******************
    WRITE_RESPONSE: begin
        S_WREADY = 1'b1;
        S_BRESP = 2'b00;
        S_BVALID = 1'b1;
        end
    endcase
end

//******************* Write Data Channel M_RREADY *******************
always @(posedge ACLK or negedge ARESETN) begin

    if (!ARESETN) begin
        for (i = 0; i < (2**ADDRESS_WIDTH) ; i = i+1)
            MEM [i] <= 32'b0;
    end
    else begin
        if ((S_Current_State == WRITE_RESPONSE) && M_WVALID && S_WREADY)
            MEM [M_ARADDR] <= M_WDATA;
    end
end
endmodule