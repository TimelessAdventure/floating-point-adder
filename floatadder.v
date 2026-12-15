`timescale 1ns / 1ps

module floatadder (
    input  [3:0] c1,
    input  [3:0] c2,
    input  [1:0] e1,
    input  [1:0] e2,
    output [4:0] c,
    output [1:0] e
);

  wire sign;
  assign sign = (e1 > e2) ? 0 : 1;

  wire [3:0] diff;
  assign diff = sign ? (e2 - e1) : (e1 - e2);  //subtractor

  wire [3:0] shift;
  assign shift = sign ? c1 : c2;  //mux

  wire [3:0] shifter;  //shifter
  assign shifter = shift >> diff;

  wire [3:0] add1;
  assign add1 = shifter;

  wire [3:0] add2;
  assign add2 = sign ? c2 : c1;  //mux
  wire [3:0] eval;
  wire [1:0] cval;

  assign eval = sign ? e2 : e1;  //mux
  assign c = add1 + add2;
  assign e = eval;
endmodule
