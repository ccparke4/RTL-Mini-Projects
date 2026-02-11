module kogge_stone_adder #(
    parameter int N = 8     // width must be power of 2
)(
    input logic [N-1:0]     A, B,
    input logic             Cin,
    output logic [N-1:0]    Sum,
    output logic            Cout
);

    // preprocessing
    logic [N-1:0] p_in, g_in;
    assign p_in = A ^ B;
    assign g_in = A & B;

    // prefix tree (staging buffers)
    // log2(N) satges
    localparam int STAGES = $clog2(N);

    // hold p & g at each stage storage
    // [STAGE][BIT]
    logic [N-1:0] P [STAGES:0];
    logic [N-1:0] G [STAGES:0];

    // initialize stage 0 with inputs
    assign P[0] = p_in;
    assign G[0] = g_in;

    genvar s, i;        // s=stage i=Bit
    generate
        for (s = 0; s < STAGES; s++) begin : stage_loop
            // strid doubles each stage
            localparam int stride = 1 << s;
            for (i = 0; i < N; i++) begin : bit_loop
                if (i < stride) begin
                    // transparent buffer, no lower neighbor
                    assign G[s+1][i] = G[s][i];
                    assign P[s+1][i] = P[s][i];
                end else begin
                    // dot operator - black cell
                    assign G[s+1][i] = G[s][i] | (P[s][i] & G[s][i-stride]);
                    assign P[s+1][i] = P[s][i] & P[s][i-stride];
                end
            end
        end
    endgenerate

    // post-processing
    // carry into bit 'i' simply the group gen for last stage
    logic [N-1:0] carries;

    assign carries[0] = Cin;

    always_comb begin
        for (int k = 1; k < N; k++) begin
           // The Carry for bit 'k' is the Generate output of bit 'k-1' from the final stage
           // We must also include the Cin effect: G_total | (P_total & Cin)
           carries[k] = G[STAGES][k-1] | (P[STAGES][k-1] & Cin);
        end
    end

endmodule