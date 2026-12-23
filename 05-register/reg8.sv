// Build an 8-bit register with a synchronous, active-high reset.
// On a rising clock edge: reset clears q to 0; otherwise, if en is 1, q takes d;
// otherwise q keeps its value. Reset wins over en.

module reg8 (
    input  logic       clk, rst, en,
    input  logic [7:0] d,
    output logic [7:0] q
);
  // TODO: replace these placeholder assignments with your design.
   always_ff @(posedge clk)
      if(rst) q <= 0;
      else if (en) q <= d;
   
endmodule
