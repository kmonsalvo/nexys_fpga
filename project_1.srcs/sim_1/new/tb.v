`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/19/2024 09:58:19 AM
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb();

reg clk;
reg rst;
reg btnu, btnd;
wire led_0;
wire led_1;
wire led_2;
wire led_3;
wire led_4;
wire led_5;
wire CA;
wire CB;
wire CC;
wire CD;
wire CE;
wire CF;
wire CG;
wire DP;
wire [7:0] AN;


always #5 clk = ~clk;

initial begin
    clk  = 1'b0;
    rst  = 1'b0;
    btnd = 1'b0;
    btnu = 1'b0;
    #10000;
    rst = 1'b1;
    #1000000;
    btnu = 1'b1; #100; btnu = 1'b0; //push up button
    #1000000;
    btnd = 1'b1; #100; btnd = 1'b0; //push down button
    #1000000;

end


main dut(
    .CLK100MHZ(clk),
    .sysRst(rst),
    .btnl(1'b0),
    .btnr(1'b0),
    .btnu(btnu),
    .btnd(btnd),
    .btnc(1'b0),
    .led_0(led_0),
    .led_1(led_1),
    .led_2(led_2),
    .led_3(led_3),
    .led_4(led_4),
    .led_5(led_5),
	.CA(CA),
	.CB(CB),
	.CC(CC),
	.CD(CD),
	.CE(CE),
	.CF(CF),
	.CG(CG),
	.DP(DP),
	.AN(AN)
    );
	
	
endmodule