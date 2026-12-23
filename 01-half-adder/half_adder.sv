// Build a half adder for the one-bit inputs a and b.
// sum is the low bit of a + b and carry is the high bit.

module half_adder (
    input  logic a, b,
    output logic sum, carry
);
  // TODO: replace these placeholder assignments with your design.
  assign sum   = a^b;
  assign carry = a&b;
endmodule
