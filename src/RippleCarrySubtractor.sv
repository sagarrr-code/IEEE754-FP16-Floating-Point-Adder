module RippleCarrySubtractor (
    input [4:0] A, B,
    output [5:0] S,
    output Cout
);

logic [6:0] C;

assign C[0] = 1'b1;
assign Cout = C[6];

FAbehavSV s0 (A[0], ~B[0], C[0], S[0], C[1]);
FAbehavSV s1 (A[1], ~B[1], C[1], S[1], C[2]);
FAbehavSV s2 (A[2], ~B[2], C[2], S[2], C[3]);
FAbehavSV s3 (A[3], ~B[3], C[3], S[3], C[4]);
FAbehavSV s4 (A[4], ~B[4], C[4], S[4], C[5]);
FAbehavSV s5 (1'b0, 1'b1, C[5], S[5], C[6]);

endmodule