// Watch the serial input din, one bit per rising clock edge.
// found is 1 for the cycle after the last three bits were 1, 0, 1.
// Matches may overlap: the input 10101 gives two matches.
// Reset is synchronous, active high, and forgets the bits seen so far.
// Use a Moore state machine: found depends only on the state.

module sequence_detector (
    input  logic clk, rst, din,
    output logic found
);
  // TODO: replace these placeholder assignments with your design.
logic [2:0] seq;
   always @(posedge clk)
      if(rst) seq <= 0;
      else
      case(seq)
	0: if (din) seq <= 3'b001;
	3'b001: if(din) seq <= 3'b001;
	          else seq <= 3'b010;
	3'b010: if(din) seq <=3'b101;
	          else seq <= 0;
	3'b101: if(din) seq <= 3'b001;
	          else seq <= 3'b010; //wrap around
      endcase // case (seq)

   always_comb
      if(seq == 3'b101) found = 1'b1;
	else found = 1'b0;
endmodule
