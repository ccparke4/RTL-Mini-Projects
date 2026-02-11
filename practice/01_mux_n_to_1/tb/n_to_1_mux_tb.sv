`timescale 1ns / 1ps

module n_to_1_mux_tb;

    // params
    localparam int N = 5;   // # of inputs
    localparam int W = 8;   // Data width (8'bit buses)

    // signals
    logic [N-1:0][W-1:0]    data_i;
    logic [$clog2(N)-1:0]   sel_i;
    logic [W-1:0]           data_o;

    // DUT instantiation
    n_to_1_mux #(
        .N(N),
        .W(W)
    ) dut (
        .data_i (data_i),
        .sel_i  (sel_i),
        .data_o (data_o)
    );

    // test
    initial begin
        // init inputs
        for (int i = 0; i < N; i++) begin
            // fill with vals
            data_i[i] = 8'h10 + i;
            $display("Input[%0d] = %h", i, data_i[i]);
        end

        // settle
        #10;

        // loop through all select vals
        for (int s = 0; s < (1 << $clog2(N)); s++) begin
            sel_i = s;
            #10;        // wait for comb logic delay

            // self checking
            if (s < N) begin
                // valid range 0 -> 4
                if (data_o !== data_i[s]) begin
                    $error("[FAIL] Sel=%0d | Expected %h | Got %h", s, data_i[s], data_o);
                end else begin
                    $display("[PASS] Sel=%0d | Out=In[%0d] (%h)", s, s, data_o);
                end
            end
            else begin
                // invalid ranges
                if (data_o !== 8'h00) begin
                    $error("[FAIL] Sel=%0d (Invalid) | Expected 00 | Got %h", s, data_o);
                end else begin
                    $display("[PASS] Sel=%0d (Invalid) | Output safely defaulted to 00", s);
                end
            end
        end

        // finish
        $finish;
    end

    // dump waves
    initial begin
        $dumpfile("n_to_1_mux.vcd");
        $dumpvars(0, n_to_1_mux_tb);
    end
    

endmodule