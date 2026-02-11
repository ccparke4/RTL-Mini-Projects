(* dont_touch = "true" *)                   // synth tools leave alone
(* allow_combinatorial_loops = "true" *)    // tell synth tools this is intentional
module #(
    parameter STAGES = 5 // must be odd
) (
    input   wire enable,
    output  wire ro_out
);

    wire [STAGES-1:0] w;

    // std. ring osc.: NAND -> INVERTER_STAGES -> Feedback
    // delay of these gates determine freq

    // Stage 0: NAND with enable (control)
    assign w[0] = ~(enable & w[STAGES-1]);

    // stages 1 to N inverters
    genvar i;
    generate
        for (i = 1; i < STAGES; i = i + 1) begin : loop_stage
            // keep to prevent merging inverters into a wire
            (* keep = "true" *) wire stage_out;
            assign stage_out = ~w[i-1];
            assign w[i] = stage_out;
        end
    endgenerate

    assign ro_out = w[STAGES-1];

endmodule