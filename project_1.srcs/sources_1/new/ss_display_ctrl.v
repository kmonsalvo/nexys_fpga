`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/19/2024 08:38:54 AM
// Design Name: 
// Module Name: ss_display_ctrl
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


module ss_display_ctrl(
    input clk,
    input rst,
    input count_up,
    input count_down,
    output reg [7:0] cd_array,
    output reg [7:0] an
    );


reg [15:0] count;    //16-bit counter
reg [3:0] display_count;

//1ms counter
always @(posedge clk or negedge rst) begin
  if (rst == 1'b0) begin
      count <= 16'h0000;
  end else begin
      count <= count + 1'b1;
      if (count >= 16'h2710) begin
          count <= 16'h0000;
      end
  end
end

//combinational logic that asserts 2 anodes for 0.25ms
always @ (*) begin
    if (rst == 1'b0) begin
        an  = 8'hff;
    end else begin
        if (count > 16'h0000 && count <= 16'h09c4) begin
            an       = 8'hee;
         end else if (count > 16'h09c4 && count <= 16'h1388) begin
            an       = 8'hdd; 
         end else if (count > 16'h1388 && count <= 16'h1dc4) begin
            an       = 8'hbb;
         end else if (count > 16'h1dc4 && count <= 16'h2710) begin
            an       = 8'h77;
         end
     end
end

//counts up when button is pushed
always @ (posedge clk or negedge rst) begin
    if (rst == 1'b0) begin
        display_count   = 4'h0;
    end else begin
        if (count_up) begin
          display_count <= display_count + 4'b0001;
        end else if (count_down) begin
          display_count <= display_count - 4'b0001;
        end
    end                
end

//charges cathodes based on display count
always @ (display_count, rst) begin
    if (rst == 1'b0) begin
       cd_array <= 8'hff;
    end else begin
        case (display_count)
            4'h0	: 	cd_array <= 8'hc0; //display #0
            4'h1	: 	cd_array <= 8'hf9; //display #1
            4'h2	: 	cd_array <= 8'ha4; //display #2
            4'h3	: 	cd_array <= 8'hb0; //display #3
            4'h4	: 	cd_array <= 8'h99; //display #4
            4'h5	: 	cd_array <= 8'h92; //display #5
            4'h6	: 	cd_array <= 8'h82; //display #6
            4'h7	: 	cd_array <= 8'hf8; //display #7
            4'h8	: 	cd_array <= 8'h80; //display #8
            4'h9	: 	cd_array <= 8'h98; //display #9
            4'ha	: 	cd_array <= 8'h88; //display #A
            4'hb	: 	cd_array <= 8'h83; //display #B
            4'hc	: 	cd_array <= 8'hc6; //display #C
            4'hd	: 	cd_array <= 8'ha1; //display #D
            4'he	: 	cd_array <= 8'h86; //display #E
            4'hf	:   cd_array <= 8'h8e; //display #F
            default :   cd_array <= 8'h0e; //display -
        endcase
    end
end


endmodule
