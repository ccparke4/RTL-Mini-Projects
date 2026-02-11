module half_adder(
    input logic a,
    input logic b,
    output logic sum,
    output logic c_out
);

// simple
assign sum = a ^ b;
assign c_out = a & b;

endmodule