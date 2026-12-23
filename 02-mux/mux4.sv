// Build a multiplexer: y is the 8-bit input d0, d1, d2 or d3,
// chosen by the 2-bit input sel (0 selects d0).

module mux4 (
    input  logic [7:0] d0, d1, d2, d3,
    input  logic [1:0] sel,
    output logic [7:0] y
);
  // TODO: replace these placeholder assignments with your design.
   always_comb
     case(sel)
       2'b00: y = d0;
       2'b01: y = d1;
       2'b10: y = d2;
       2'b11: y = d3;
     endcase
  // assign y = 8'h00;
endmodule
