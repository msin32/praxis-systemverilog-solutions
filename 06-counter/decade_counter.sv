// Count 0, 1, ... 9, 0, 1, ... on rising clock edges while en is 1.
// Reset is synchronous, active high, wins over en and clears the count.
// last is 1 whenever the count is 9.

module decade_counter (
    input  logic       clk, rst, en,
    output logic [3:0] count,
    output logic       last
);
  // TODO: replace these placeholder assignments with your design.
   always_ff @(posedge clk)
      if (rst)
	 count <= 0;
      else if (en) 
	if (count == 9)
	  count <= 0;
	else
	  count <= count+1;
   always_comb
      if (count == 9)
	last = 1;
      else last = 0;
endmodule
