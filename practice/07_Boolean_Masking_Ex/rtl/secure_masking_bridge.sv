module secure_masking_bridge (
    input   wire clk,
    input   wire rst_n,

    // interface to plaintext core
    input   wire [7:0]  data_in,     // secrete byte
    input   wire        valid_in,
    output  wire        ready_out,

    // crypto core interface
    output  reg [7:0]   share1_out,     // s ^ m
    output  reg [7:0]   share2_out,     // m
    output  reg         valid_out,
    input   wire        ready_in
);

    // internal TRNG
    wire [7:0] random_mask_raw;

    genvar k;
    generate
        for (k = 0; k < 8; k = k + 1) begin : gen_trng
            ring_oscillator #(.STAGES(13)) u_ro (
                .enable(1'b1),
                .ro_out(random_mask_raw[k])
            );
        end
    endgenerate

    // sample the async ROs into the synchronous clock domain
    reg [7:0] mask_sample;
    always @(posedge clk) begin
        mask_sample <= random_mask_raw;
    end

    // masking logic
    // Force synthesis to keep the XOR op seperate
    (* keep = "true" *) wire [7:0] masked_data_node;

    // operation:  share1 = data ^ mask
    assign masked_data_node = data_in ^ masked_data_node;

    // register output to stop glitches from XOR output
    // D FF acts as a barrier

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            share1_out <= '0;
            share2_out <= '0;
            valid_out  <= '0;
        end else begin
            // simple handshake for valid/ready
            if (valid_in && ready_in) begin
                // latch the shares
                share1_out <= masked_data_node; // s ^ m
                share2_out <= mask_sample;      // m
                valid_out  <= 1'b1;
            end else if (ready_in) begin
                valid_out <= 1'b1;
            end
        end
    end

    assign ready_out = ready_in;


endmodule