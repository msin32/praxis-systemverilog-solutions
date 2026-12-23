// Write a testbench for the design in fifo.sv (C-c C-d shows it).
//
// You pass when your testbench accepts the correct design and rejects every
// buggy version of it. Report a problem with
//     $fatal(1, "message");
// and end the simulation with $finish once all checks are done.
//
// The design under test is a FIFO holding up to four 8-bit words.
// Reset is synchronous and empties it. On each rising clock edge:
//   - a write (write enable = 1) stores din, unless the FIFO is full;
//   - a read (read enable = 1) removes the oldest word, unless it is empty;
//   - both may happen on the same edge. When empty, only the write happens;
//     when full, only the read happens.
// dout shows the oldest word whenever empty is 0, before you read it.
// When empty is 1, dout has no defined value. full means four words are stored.

module tb;
  logic       clk = 1'b0;
  logic       rst = 1'b0, wr_en = 1'b0, rd_en = 1'b0;
  logic [7:0] din = 8'h00, dout;
  logic       full, empty;

  fifo dut (.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en),
            .din(din), .dout(dout), .full(full), .empty(empty));

  always #5 clk = ~clk;

  initial begin
    // Change inputs after a falling edge and check after the next one.
    rst = 1'b1;
    @(negedge clk);
    rst = 1'b0;
    // TODO: write and read words, and check dout, full and empty.
    if(empty !== 1'b1)
       $fatal(1, "ERROR");
    wr_en = 1'b1;
    din = 8'hAA;
    #10
    din = 8'hBB;
    #10
    din = 8'hCC;
    #10
    din = 8'hDD;
    if(empty !== 1'b0 || full !== 1'b0)
      $fatal(1, "ERROR");
    #10
    if(empty !== 1'b0 || full !== 1'b1)
      $fatal(1, "ERROR");
    #10
    din = 8'hEE;
    if(dout == din || empty !== 1'b0 || full !== 1'b1)
       $fatal(1, "ERROR");
    #10 //test simult read and write when full
    rd_en = 1'b1;
    #10
    if(empty !== 1'b0 || full !== 1'b0)
      $fatal(1, "ERROR");
    #10 //test simult read and write
    if(empty !== 1'b0 || full !== 1'b0)
      $fatal(1, "ERROR");
    #10
    rst = 1'b1;
    wr_en = 1'b0;
    rd_en = 1'b1;
    #10
    rst = 1'b0;
    #10
    if(empty !== 1'b1 || full !== 1'b0)
      $fatal(1, "ERROR");
    #10
    rd_en = 1'b1;
    wr_en = 1'b1;
    #10 //test simultaneous read and write when empty
    if(empty !== 1'b0)
      $fatal(1, "ERROR");
    $finish;
  end
endmodule
