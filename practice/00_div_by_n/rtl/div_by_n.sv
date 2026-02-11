module div_by_N #(
  parameter N_DIV = 5
)(
  input  clk,
  input  rstn,
  output clk_div
);

  logic [$clog2(N_DIV)-1:0] count_pos;
  logic [$clog2(N_DIV)-1:0] count_neg;
  logic started;  // Flag: has posedge occurred?

  // Posedge counter + set started flag
  always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
      count_pos <= 0;
      started <= 0;
    end
    else begin
      started <= 1;  // First posedge seen
      if (count_pos < N_DIV - 1)
        count_pos <= count_pos + 1;
      else 
        count_pos <= 0;
    end
  end

  // Negedge counter - only runs after first posedge
  always @(negedge clk or negedge rstn) begin 
    if (!rstn) 
      count_neg <= 0;
    else if (started) begin  // Wait for posedge first
      if (count_neg < N_DIV - 1) 
        count_neg <= count_neg + 1;
      else
        count_neg <= 0;
    end
  end

  // Combine counters
  wire [$clog2(2*N_DIV)-1:0] edge_index;
  assign edge_index = count_pos + count_neg + ((count_pos < count_neg) ? N_DIV : 0);
  
  assign clk_div = (edge_index < N_DIV);

endmodule