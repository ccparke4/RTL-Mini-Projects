`timescale 1ns/1ps

// same as ripple carry TB, chnaged instances

module cla_4bit_tb;

    // config
    localparam int N = 8;
    localparam int NUM_TESTS = 100;

    // signals
    logic [N-1:0] A, B;
    logic         Cin;
    logic [N-1:0] Sum;
    logic         Cout;

    // instatiate DUT
    cla_4bit dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // vars for verification
    logic [N:0] expected;
    int errors = 0;

    initial begin
        $display(" Testing %0d-bit Ripple Carry Adder", N);

        // corner cases

        // 0 + 0
        check_case(0, 0, 0);        

        // overflow
        check_case('1, 1, 0);

        // ripple test
        check_case({N{1'b1}} / 3 * 2, {N{1'b1}} / 3, 0);

        // random test
        $display("Running %0d Random Tests...", NUM_TESTS);
        for (int i = 0; i < NUM_TESTS; i++) begin
            void'(std::randomize(A,B,Cin));
            check_case(A,B,Cin);
        end

        // report
        $display("");
        $display("");
        if (errors == 0)
            $display("SUCESS: Tests passed");
        else
            $display("FAIL: Found %0d mismatches", errors);
        
        $display("");
        $finish;
    end

    // helper task
    // task applies inputs, waits, and checks output
    task check_case(input [N-1:0] in_a, input [N-1:0] in_b, input in_cin);
        begin
            // drive inputs
            A = in_a;
            B = in_b;
            Cin = in_cin;

            // settle
            #10;

            // calc golden model
            expected = A + B + Cin;

            // compare
            if ({Cout, Sum} !== expected) begin
                $error("FAIL at Time %0t: %h + %h + %b = %h (Expected %h)", 
                       $time, A, B, Cin, {Cout, Sum}, expected_result);
                errors++;
            end
        end
    endtask

endmodule