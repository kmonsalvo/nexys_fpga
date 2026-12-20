module spi_flash_if (
  input               clk,
  input               rst,
  input               so,
  input               start_read,
  output  reg [32:0]  so_read;
  output              read_done;
  output  reg         cs,
  output  reg         sclk,
  output  reg         si
);

wire [7:0] inst = 8'h9F;

reg [7:0] inst_cnt;


assign read_done = (inst_cnt >= 8'h22); 

//SPI Protocol Counter
always @ (posedge clk or negedge rst) begin
  if (rst == 1'b0) begin
    inst_cnt <= 8'h00;
  end else begin
    if (start_read == 1'b1) begin
      inst_cnt <= inst_cnt + 8'h01;
    end else if (read_done == 1'b1) begin
      inst_cnt <= 8'h00;
    end
end

//handle spi in (SI)
always @ (posedge clk or negedge rst) begin
  if (rst == 1'b0) begin
    si      <= 1'b0;
    cs      <= 1'b1;     
    so_read <= 32'h00000000;
  end else begin
    if (start_read) begin
      case (inst_cnt)
        8'h00 : cs <= 1'b1;
        8'h01 : cs <= 1'b0;
        8'h02 : si <= inst[7]; 
        8'h03 : si <= inst[6]; 
        8'h04 : si <= inst[5]; 
        8'h05 : si <= inst[4]; 
        8'h06 : si <= inst[3]; 
        8'h07 : si <= inst[2]; 
        8'h08 : si <= inst[1]; 
        8'h09 : si <= inst[0];
        8'h0a : so_read[ 0] <= so; 
        8'h0b : so_read[ 1] <= so; 
        8'h0c : so_read[ 2] <= so; 
        8'h0d : so_read[ 3] <= so; 
        8'h0e : so_read[ 4] <= so; 
        8'h0f : so_read[ 5] <= so; 
        8'h10 : so_read[ 6] <= so; 
        8'h11 : so_read[ 7] <= so;
        8'h12 : so_read[ 8] <= so; 
        8'h13 : so_read[ 9] <= so; 
        8'h14 : so_read[10] <= so; 
        8'h15 : so_read[11] <= so; 
        8'h16 : so_read[12] <= so; 
        8'h17 : so_read[13] <= so; 
        8'h18 : so_read[14] <= so; 
        8'h19 : so_read[15] <= so;
        8'h1a : so_read[16] <= so; 
        8'h1b : so_read[17] <= so; 
        8'h1c : so_read[18] <= so; 
        8'h1d : so_read[19] <= so; 
        8'h1e : so_read[20] <= so; 
        8'h1f : so_read[21] <= so; 
        8'h20 : so_read[22] <= so; 
        8'h21 : so_read[23] <= so;
        8'h22 : cs <= 1'b1;
        default : begin
          si      <= 1'b0;
          cs      <= cs;
          so_read <= so_read;
        end
      endcase        
    end
  end
end

endmodule
