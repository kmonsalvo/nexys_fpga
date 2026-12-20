`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Monsalvo LLC
// Engineer: Kevin Monsalvo
// 
// Create Date: 04/18/2024 01:30:18 AM
// Design Name: Nexys4 Projects
// Module Name: main
// Target Devices: Artix-7 FPGA and other sensors
// Tool Versions: 
// Description: Verilog toggles sensors on Nexys4 DDR Board
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module main(
  input   CLK100MHZ,
  input   sysRst,
  input 	btnl,
  input 	btnr,
  input 	btnu,
  input 	btnd,
  input 	btnc,
  input   so,
  output  si,
  output  sck,
  output  cs,
  output 	led_0,
  output 	led_1,
  output 	led_2,
  output 	led_3,
  output 	led_4,
  output 	led_5,
  output	CA, //drives part of the seven segment display
  output	CB,
  output	CC,
  output	CD,
  output	CE,
  output	CF,
  output	CG,
  output	DP,
  output [7:0] AN //controls which segment is on
);
 
  wire pllLock;
  wire sysClk;
  wire [7:0] anBus, cdBus;
  wire start_read;
  
  assign led_0 = 1'b1;
  assign led_1 = 1'b0;  
  assign led_2 = btnr;
  assign led_3 = btnu;
  assign led_4 = sysRst;  
  assign led_5 = pllLock;
  
  assign AN = anBus;
  assign CA = cdBus[0];
  assign CB = cdBus[1];
  assign CC = cdBus[2];
  assign CD = cdBus[3];
  assign CE = cdBus[4];
  assign CF = cdBus[5];
  assign CG = cdBus[6];
  assign DP = cdBus[7];
  
  assign sck = sysClk; 
   
  //PLL
  clk_wiz_0 pll_1
  (
     .clk_out1(sysClk), //10MHz clock
     .reset(~sysRst),
     .locked(pllLock),
     .clk_in1(CLK100MHZ)
  );
  
  //Seven segment display controller
  ss_display_ctrl ss_ctrl_inst
  (
     .clk(sysClk),
     .rst(sysRst),
     .count_up(btnu),
     .count_down(btnd),
     .cd_array(cdBus),
     .an(anBus) 
  );


  //button detector
  btnc_detect edge_detector
  (
    .clk              (sysClk),
    .rst              (sysRst),
    .signal_in        (btnc),
    .pos_edge_detected(start_read),
    .neg_edge_detected( )
  );


  //spi flash controller
  spi_flash_if spi_flash_ctrl 
  (
    .clk        (sysClk),
    .rst        (sysRst),
    .so         (so),
    .start_read (start_read),
    .so_reg     (so_read)
    .cs         (cs),
    .si         (si)
  );
 
endmodule
