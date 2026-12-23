// Add the 8-bit numbers a and b and the carry-in bit cin.
// sum is the low eight bits of the result and cout is the ninth bit.

module adder (
    input  logic [7:0] a, b,
    input  logic       cin,
    output logic [7:0] sum,
    output logic       cout
);
  // TODO: replace these placeholder assignments with your design.
  logic [8:0] val;
  assign val = a+b+cin;
  assign sum  = val[7:0];
  assign cout = val[8];
endmodule
