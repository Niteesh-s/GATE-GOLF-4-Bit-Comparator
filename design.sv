`timescale 1ns/1ps
module comparator (
    input  [3:0] A,
    input  [3:0] B,
    output GT,
    output EQ,
    output LT
);

wire x3;

xor (x3, A[3], B[3]);


wire e3;

not (e3, x3);

wire x2, x1, x0;
wire e2, e1, e0;

xor (x2, A[2], B[2]);
xor (x1, A[1], B[1]);
xor (x0, A[0], B[0]);

not (e2, x2);
not (e1, x1);
not (e0, x0);

wire nB3;
wire g3;

not (nB3, B[3]);
and (g3, A[3], nB3);

wire nB2;
wire g2_temp, g2;

not (nB2, B[2]);
and (g2_temp, e3, A[2]);
and (g2, g2_temp, nB2);


wire nB1;
wire p2;
wire g1_temp1, g1;

not (nB1, B[1]);

and (p2, e3, e2);
and (g1_temp1, p2, A[1]);
and (g1, g1_temp1, nB1);


wire nB0;
wire p1;
wire g0_temp, g0;

not (nB0, B[0]);

and (p1, p2, e1);
and (EQ, p1, e0);
and (g0_temp, p1, A[0]);
and (g0, g0_temp, nB0);

wire gt_temp1, gt_temp2;

or (gt_temp1, g3, g2);
or (gt_temp2, g1, g0);
or (GT, gt_temp1, gt_temp2);
  
wire gt_or_eq;

or (gt_or_eq, GT, EQ);
not (LT, gt_or_eq);
endmodule
