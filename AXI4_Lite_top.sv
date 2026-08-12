module AXI4_Lite_top #(
    parameter ADDRESS_WIDTH = 32,
    parameter DATA_BUS_WIDTH = 32
)(
    input   [ADDRESS_WIDTH-1:0]         Target_Address_In,
    input   [DATA_BUS_WIDTH-1:0]        Data_In,
    input                               Start_Read,
    input                               Start_Write,
    input                               ACLK, ARESETN,
    output   [DATA_BUS_WIDTH-1:0]       Data_Out
);

    

//Read Address Channel
    wire   [ADDRESS_WIDTH-1:0]         M_ARADDR;
    wire   [3:0]                       M_ARCACHE;
    wire   [2:0]                       M_ARPROT;
    wire                               M_ARVALID;
    wire                               S_ARREADY;

//Read Data Channel
    wire   [DATA_BUS_WIDTH-1:0]        S_RDATA;                     
    wire        [1:0]                  S_RRESP;
    wire                               S_RVALID;
    wire                               M_RREADY;

//Write Address Channel
    wire    [ADDRESS_WIDTH-1:0]        M_AWADDR;
    wire   [3:0]                       M_AWCACHE;
    wire   [2:0]                       M_AWPROT;
    wire                               M_AWVALID;
    wire                               S_AWREADY;

//Write Data Channel
    wire   [DATA_BUS_WIDTH-1:0]        M_WDATA;
    wire           [3:0]               M_WSTRB;
    wire                               M_WVALID;
    wire                               S_WREADY;

//Write Response Channel
    wire            [1:0]              S_BRESP;
    wire                               S_BVALID;
    wire                               M_BREADY;

//Declare the Master Block
AXI4_Lite_Master_Interface #(
    .ADDRESS_WIDTH(ADDRESS_WIDTH),
    .DATA_BUS_WIDTH(DATA_BUS_WIDTH)
) Master (
    .Target_Address_In(Target_Address_In),
    .Data_In(Data_In),
    .Start_Read(Start_Read),
    .Start_Write(Start_Write),

    .ACLK(ACLK), 
    .ARESETN(ARESETN),

    .M_ARADDR(M_ARADDR),
    .M_ARCACHE(M_ARCACHE),
    .M_ARPROT(M_ARPROT),
    .M_ARVALID(M_ARVALID),
    .S_ARREADY(S_ARREADY),

//Read Data Channel
    .S_RDATA(S_RDATA),                     
    .S_RRESP(S_RRESP),
    .S_RVALID(S_RVALID),
    .M_RREADY(M_RREADY),
    .M_RDATA(Data_Out),

//Write Address Channel
    .M_AWADDR(M_AWADDR),
    .M_AWCACHE(M_AWCACHE),
    .M_AWPROT(M_AWPROT),
    .M_AWVALID(M_AWVALID),
    .S_AWREADY(S_AWREADY),

//Write Data Channel
    .M_WDATA(M_WDATA),
    .M_WSTRB(M_WSTRB),
    .M_WVALID(M_WVALID),
    .S_WREADY(S_WREADY),

//Write Response Channel
    .S_BRESP(S_BRESP),
    .S_BVALID(S_BVALID),
    .M_BREADY(M_BREADY)
);

//Declare the Slave Block
AXI4_Lite_Slave_Interface #(
    .ADDRESS_WIDTH(ADDRESS_WIDTH),
    .DATA_BUS_WIDTH(DATA_BUS_WIDTH)
) Slave (
    .ACLK(ACLK), 
    .ARESETN(ARESETN),

    .M_ARADDR(M_ARADDR),
    .M_ARCACHE(M_ARCACHE),
    .M_ARPROT(M_ARPROT),
    .M_ARVALID(M_ARVALID),
    .S_ARREADY(S_ARREADY),

//Read Data Channel
    .S_RDATA(S_RDATA),                     
    .S_RRESP(S_RRESP),
    .S_RVALID(S_RVALID),
    .M_RREADY(M_RREADY),

//Write Address Channel
    .M_AWADDR(M_AWADDR),
    .M_AWCACHE(M_AWCACHE),
    .M_AWPROT(M_AWPROT),
    .M_AWVALID(M_AWVALID),
    .S_AWREADY(S_AWREADY),

//Write Data Channel
    .M_WDATA(M_WDATA),
    .M_WSTRB(M_WSTRB),
    .M_WVALID(M_WVALID),
    .S_WREADY(S_WREADY),

//Write Response Channel
    .S_BRESP(S_BRESP),
    .S_BVALID(S_BVALID),
    .M_BREADY(M_BREADY)
);



endmodule