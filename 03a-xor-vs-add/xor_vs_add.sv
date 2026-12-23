// a ^ b and a + b look alike but they are different operations.
//   x        is the bitwise XOR of a and b.
//   sum      is a + b, truncated to eight bits.
//   overflow is 1 when a + b does not fit in eight bits (the true sum is above 255).
// XOR adds each bit position on its own and throws the carries away, so the
// two agree only when no position has a 1 in both a and b.

module xor_vs_add (
    input  logic [7:0] a, b,
    output logic [7:0] x, sum,
    output logic       overflow
);
  // TODO: replace these placeholder assignments with your design.
  assign x        = a^b;
  logic [8:0] bigsum;
  assign bigsum = 9'(a)+9'(b);
  assign sum      = bigsum[7:0];
  assign overflow = bigsum[8];
endmodule
