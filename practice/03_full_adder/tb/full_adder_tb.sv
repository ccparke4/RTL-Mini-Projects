`timescale 1ns / 1ps

module full_adder_tb;
    // signals
    logic a, b, c_in;
    logic sum, c_out;

    // instatiate DUT
    full_adder dut (
        .a(a),
        .b(b),
        .c_in(c_in),
        .sum(sum),
        .c_out(c_out)
    );

    // test logic
    initial begin
        // vars for loop and error
        int errors = 0;
        logic [1:0] expected;

        for (int i = 0; i < 8; i++) begin
            
            // A. Stimulus: Map the loop variable 'i' directly to inputs
            // i=0 -> 000, i=1 -> 001, etc.
            {a, b, c_in} = i[2:0];

            // B. Wait for logic to settle
            #10;

            // C. The Golden Model (Mathematical Check)
            // We calculate what the answer *should* be using simple math.
            expected = a + b + c_in;

            // D. The Check
            // Compare DUT output {c_out, sum} against Mathematical Truth
            if ({c_out, sum} !== expected) begin
                $display("%4t | %b %b  %b  |  %b    %b  |    %b        %b    | FAIL!", 
                         $time, a, b, c_in, sum, c_out, expected[0], expected[1]);
                errors++;
            end else begin
                $display("%4t | %b %b  %b  |  %b    %b  |    %b        %b    | PASS", 
                         $time, a, b, c_in, sum, c_out, expected[0], expected[1]);
            end
        end

        $display("\n\n\n");
        if (errors == 0) begin
             $display("SUCCESS: All tests passed!");
        end else begin
             $display("FAILURE: Found %0d mismatches.", errors);
        end
        $display("\n\n DONE");

        $finish;

    end
endmodule