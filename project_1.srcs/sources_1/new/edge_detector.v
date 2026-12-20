module edge_detector (
  input   clk,
  input   rst,
  input   signal_in,
  output  pos_edge_detected,
  output  neg_edge_detected
); 

reg [1:0] det_reg;

assign pos_edge_detected = ~det_reg[1] &  det_reg[0];
assign neg_edge_detected =  det_reg[1] & ~det_reg[0];

always @ (posedge clk or negedge rst) begin
    if (rst == 1'b0) begin
      signal_reg <= 2'd00;
    end else begin
      det_reg[0] <= signal_in;
      det_reg[1] <= det_reg[0];
    end
end

endmodule
