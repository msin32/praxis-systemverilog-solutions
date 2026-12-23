// Write a testbench for the design in adder.sv (C-c C-d shows it).
//
// You pass when your testbench accepts the correct design and rejects every
// buggy version of it. Report a problem with
//     $fatal(1, "message");
// and end the simulation with $finish once all checks are done.
//
// The design under test is an 8-bit adder with inputs a, b and cin and
// outputs sum (low eight bits of a + b + cin) and cout (the ninth bit).

module tb;
  logic [7:0] a = 8'h00, b = 8'h00, sum;
  logic       cin = 1'b0, cout;

  adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

  initial begin
    // TODO: apply inputs, wait for them to settle (#10), then check sum and cout.
     a = 8'd01;
     b = 8'd01;
     cin = 1'b1;
    #10;
     if(sum !== 8'd3 || cout !== 1'b0)
	$fatal(1, "FAIL");
     //standard carry
     a = 8'hF0;
     b = 8'hF0;
     cin = 1'b0;
     #10
     if(sum !== 8'hE0 || cout !== 1'b1)
       $fatal(1, "FAIL");
     //carry-out caused by carry-in
     //make a+b=8'b1111 1111 and cin=1
     a = 8'b11110000;
     b = 8'b00001111;
     cin = 1'b1;
     #10
     if(sum !== 8'h00 || cout !== 1'b1)
       $fatal(1, "FAIL");
    $finish;
  end
endmodule
