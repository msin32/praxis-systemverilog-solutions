// Write a testbench for the design in decade_counter.sv (C-c C-d shows it).
//
// You pass when your testbench accepts the correct design and rejects every
// buggy version of it. Report a problem with
//     $fatal(1, "message");
// and end the simulation with $finish once all checks are done.
//
// The design under test is a decade counter. It counts 0..9 and wraps,
// only while en is 1. Reset is synchronous, wins over en and clears the
// count. last is 1 whenever the count is 9.

module tb;
  logic       clk = 1'b0;
  logic       rst = 1'b0, en = 1'b0;
  logic [3:0] count;
  logic       last;

  decade_counter dut (.clk(clk), .rst(rst), .en(en), .count(count), .last(last));

  always #5 clk = ~clk;

  initial begin
    // Change inputs after a falling edge and check after the next one.
    rst = 1'b1;
    @(negedge clk);
    rst = 1'b0;
    // TODO: drive en and rst, and check count and last.
    //@negedge above blocks until 5TU passed. So we are now on negative clk edge at 5TU.
    //changes applied every rising edge (not merely positive edge) of clk to check reset count
    //test 9 count
    en = 1'b1;
    rst = 1'b0;
    #90 //9 5TU neg pulses+ 9 5TU pos pulses
    if(count !== 4'd9 || last !== 1)
       $fatal(1, "ERROR");
    #10 //next posedge goes back to 0
    if(count !== 4'd0 || last !== 0)
      $fatal(1, "ERROR");
    #10 //next posedge, test counter
    if(count !== 4'd1 || last !== 0)
      $fatal(1, "ERROR");
    rst = 1'b1;
    #10
    if(count !== 0 || last !== 0)
       $fatal(1, "ERROR");
    //test no change when en=0
    rst = 1'b0;
    en = 1'b0;
    #10
    if(count !== 0 || last !== 0)
      $fatal(1, "ERROR");

    $finish;
  end
endmodule
