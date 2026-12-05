module two2one #(parameter N = 5)(
    input [N-1:0] A, B,
    input S,
    output [N-1:0] Z
);

assign Z = S==0 ? A : B;

endmodule