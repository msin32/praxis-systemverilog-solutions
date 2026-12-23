// req has four request bits. idx is the number of the HIGHEST set bit and
// valid is 1 when any bit is set. With no request, idx is 0 and valid is 0.
// This is combinational logic: assign every output on every path.

module priority_encoder (
    input  logic [3:0] req,
    output logic [1:0] idx,
    output logic       valid
);
  // TODO: replace these placeholder assignments with your design.
   
  // assign idx   = 2'd0;
  always_comb
       casex(req)
	 4'b1xxx: idx = 2'b11;
	 4'b01xx: idx = 2'b10;
	 4'b001x: idx = 2'b01;
	 4'b0001: idx = 2'b00;
	 4'b0000: idx = 2'b00; //or default
       endcase
  assign valid = |req; //true if any bit is 1
endmodule
