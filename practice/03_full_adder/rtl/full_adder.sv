module full_adder (
    input logic a,
    input logic b,
    input logic c_in,
    output logic sum,
    output logic c_out
);


// logic - comb
assign sum = a ^ b ^ c_in;
assign c_out = (a & b) | (c_in & (a ^ b));     //(a & b) | (a & c_in) | (b & c_in);


endmodule