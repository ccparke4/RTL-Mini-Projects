// Code your testbench here
// or browse Examples
module div_by_n_tb;
  logic clk;
  logic rstn;
  logic clk_div;
  
  initial clk = 0;
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, div_by_n_tb);
    rstn = 0;
    #5;
    rstn = 1;
    
    #200;
    $finish;
  end
  
  div_by_n #(.N_DIV(5)) dut (
    .clk(clk),
    .rstn(rstn),
    .clk_div(clk_div)
  );
  
  
endmodule