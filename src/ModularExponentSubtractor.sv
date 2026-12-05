
module ModularExponentSubtractor (
    input [4:0] EA, EB,
    output [4:0] Diff,
    output Cout
);

wire [5:0] R;
wire [5:0] B;

RippleCarrySubtractor subtractor (
    .A(EA),
    .B(EB),
    .S(R),
    .Cout(Cout)
);

twoSIGN #(.N(6)) twosComplement (
    .A(R),
    .B(B)
);

two2one #(.N(5)) mux (
    .A(B[4:0]),
    .B(R[4:0]),
    .S(Cout),
    .Z(Diff)
);

endmodule
