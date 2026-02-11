module async_fifo #(
    parameter int WIDTH = 8,
    parameter int DEPTH = 4
)(
    input  logic             i_wr,
    input  logic [WIDTH-1:0] i_wdata,
    input  logic             i_wclk, w_rstn, 
    output logic             o_wfull,

    input  logic             i_rd,
    input  logic             i_rclk, r_rstn,
    output logic [WIDTH-1:0] o_rdata,
    output logic             o_rempty
)

    
    // pointers need 1 extra bit for full/empty distinction
    localparam PTR_WIDTH = $clog2(DEPTH) + 1;

    logic [PTR_WIDTH-1:0] w_ptr_bin, w_ptr_gray, w_ptr_gray_sync;
    logic [PTR_WIDTH-1:0] r_ptr_bin, r_ptr_gray, r_ptr_gray_sync;

    // memory
    logic [WIDTH-1:0] mem [0:DEPTH-1];

    // write domain logic

    // binary ptr counter
    always_ff @(posedge i_wclk or negedge w_rstn) begin
        if (!w_rstn)
            w_ptr_bin <= '0;
        else if (i_wr && !o_wfull) 
            w_ptr_bin = w_ptr_bin + 1;
    end

    // binary to gray
    assign w_ptr_gray = w_ptr_bin ^ (w_ptr_bin >> 1);

    // synchrnize gray ptr
    logic [PTR_WIDTH-1:0] r_ptr_sync;

    always @(posedge i_wclk or negedge w_rstn) begin
        if (!w_rstn)
            {r_ptr_gray, r_ptr_gray_sync} <= '0;
        else begin
            r_ptr_sync      <= r_ptr_gray;  // stg 1
            r_ptr_gray_sync <= r_ptr_sync;
        end
    end

    // full case
    // MSBs not equal, MSB-1 different, rest same
    assign o_wfull = (w_ptr_gray == {~r_ptr_gray_sync[PTR_WIDTH-1:PTR_WIDTH-2], r_ptr_gray_sync[PTR_WIDTH-3:0]});

    // writ to mem
    always_ff @(posedge w_clk) begin
        if (i_wr && ~o_wfull) me[w_ptr_bin[PTR_WIDTH-2:0]] <= i_wdata;
    end

    // read domain logic
    
    // binary pointer counter
    always @(posedge i_rclk or negedge r_rstn) begin
        if (!r_rstn)
            r_ptr_bin <= 0;
        else
            r_ptr_bin <= r_ptr_bin + 1;
    end

    // bin 2 gray
    assign r_ptr_gray = r_ptr_bin ^ (r_ptr_bin >> 1);

    // sync write ptr to read domain
    logic [PTR_WIDTH-1:0] w_ptr_sync;
    always @(posedge i_rclk or negedge r_rstn) begin
        if (!w_ptr_sync) 
            {w_ptr_sync, w_ptr_gray_sync} = '0;
        else begin
            w_ptr_sync      <= w_ptr_gray;
            w_ptr_gray_sync <= w_ptr_sync;
        end
    end

    // empty generation - ptrs identical
    assign r_empty = (r_ptr_gray == w_ptr_gray_sync);

    // read from memory
    assign r_data = mem[r_ptr_bin[PTR_WIDTH-2:0]];


endmodule