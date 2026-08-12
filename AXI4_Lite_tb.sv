module AXI4_Lite_tb ();

    parameter ADDRESS_WIDTH = 6 ;
    parameter DATA_BUS_WIDTH = 32;

    reg   [ADDRESS_WIDTH-1:0]         Target_Address_In_tb;
    reg   [DATA_BUS_WIDTH-1:0]        Data_In_tb;
    reg                               Start_Read_tb;
    reg                               Start_Write_tb;
    reg                               ACLK_tb, ARESETN_tb;
    wire   [DATA_BUS_WIDTH-1:0]       Data_Out_tb;

    AXI4_Lite_top #(
    .ADDRESS_WIDTH(ADDRESS_WIDTH),
    .DATA_BUS_WIDTH(DATA_BUS_WIDTH)
) DUT (
        .Target_Address_In(Target_Address_In_tb),
        .Data_In(Data_In_tb),
        .Start_Read(Start_Read_tb),
        .Start_Write(Start_Write_tb),
        .ACLK(ACLK_tb), 
        .ARESETN(ARESETN_tb),
        .Data_Out(Data_Out_tb)  
);

always #5 ACLK_tb = ~ ACLK_tb;

initial begin

    
    ACLK_tb = 0; 
    Target_Address_In_tb = 32'b0;
    Data_In_tb = 32'b0;
    Start_Read_tb = 1'b0;
    Start_Write_tb = 1'b0;
    ARESETN_tb = 1'b0;

    @(negedge ACLK_tb);
    ARESETN_tb = 1'b1;
//$readmemh("mem256.dat",DUT.Slave.MEM);
    Target_Address_In_tb = $random;
    Data_In_tb = $random;
    Start_Read_tb = 1'b1;
    Start_Write_tb = 1'b0;
    @(negedge ACLK_tb);
    Start_Read_tb = 1'b0;

    repeat(10)
        @(negedge ACLK_tb);


    Target_Address_In_tb = $random;
    Data_In_tb = $random;
    Start_Read_tb = 1'b0;
    Start_Write_tb = 1'b1;
    @(negedge ACLK_tb);
    Start_Write_tb = 1'b0;
    repeat(10)
        @(negedge ACLK_tb);

$stop;
    


end

endmodule 