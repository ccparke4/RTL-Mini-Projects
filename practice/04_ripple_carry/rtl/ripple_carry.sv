`include "03_full_adder\\rtl\\full_adder.sv"
module ripple_carry #(
    parameter int N = 32
) (
    input logic [N-1:0]     A,
    input logic [N-1:0]     B,
    input logic             Cin,
    output logic [N-1:0]    Sum,
    output logic            Cout
);

logic [N:0] carry;

assign carry[0] = Cin;          // connect input to start of chain
assign Cout     = carry[N];     // connect end of chain to output


genvar i; // gen var

generate
    for (i = 0; i < N-1; i = i + 1) begin : generate_adders
        full_adder fa(
            .a(A[i]),
            .b(B[i]),
            .c_in(carry[i]),
            .sum(Sum[i]),
            .c_out(carry[i+1])
        );
    end

endgenerate


endmodule