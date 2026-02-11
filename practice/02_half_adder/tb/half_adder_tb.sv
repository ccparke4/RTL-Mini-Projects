`timescale 1ns/1ps

module half_adder_tb;

    // signals for DUT
    logic bit0, bit1;
    logic sum, c_out;

    // instatiate
    half_adder dut (
        .a(bit0),
        .b(bit1),
        .sum(sum),
        .c_out(c_out)
    );

    // monitor: displays each change
    initial begin
        $monitor("Time=%0t | A=%b B=%b | Sum=%b Cout=%b", $time, a, b, sum, c_out);
    end

    // stimulus
    initial begin
        bit0 = 0; bit1 = 0;
        #10;

        bit0 = 1; bit1 = 0;
        #10;

        bit0 = 0; bit1 = 1;
        #10

        bit0 = 1; bit1 = 1;
        #10;

        $finish;
    end

    initial begin
        $dumpvars(0, half_adder_tb);
        $dumpfile("half_adder_tb.vcd");
    end
endmodule