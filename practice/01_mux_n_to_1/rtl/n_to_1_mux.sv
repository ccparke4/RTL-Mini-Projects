`timescale 1ns/1ps
module n_to_1_mux #(
    parameter int N = 5,    // number of inputs
    parameter int W = 1     // data width
) (
    // idea is to use a 2D array
    // pass N inputs as a single vector, index like an array [row][col] -> [input_idx][bit_idx]
    input   logic [N-1:0][W-1:0] data_i,

    // calculated sel. width ceil(log_2(5)) = 3 bits
    input   logic [$clog2(N)-1:0] sel_i,

    output  logic [W-1:0]         data_o 
);

// logic
always_comb begin
    if (sel_i < N) begin
        data_o = data_i[sel_i];
    end else begin
        data_o = '0;        // save for invalid select
    end
end

endmodule