
module MantissaNormalizer (
    input [13:0] M,
    input Cout,
    output [12:0] Mantissa
);

wire [13:0] normalized;
// this  Shift right by 1 if Cout = 1
two2one #(.N(1)) n13 (.A(M[13]), .B(Cout),    .S(Cout), .Z(normalized[13]));
two2one #(.N(1)) n12 (.A(M[12]), .B(M[13]),   .S(Cout), .Z(normalized[12]));
two2one #(.N(1)) n11 (.A(M[11]), .B(M[12]),   .S(Cout), .Z(normalized[11]));
two2one #(.N(1)) n10 (.A(M[10]), .B(M[11]),   .S(Cout), .Z(normalized[10]));
two2one #(.N(1)) n9  (.A(M[9]),  .B(M[10]),    .S(Cout), .Z(normalized[9]));
two2one #(.N(1)) n8  (.A(M[8]),  .B(M[9]),     .S(Cout), .Z(normalized[8]));
two2one #(.N(1)) n7  (.A(M[7]),  .B(M[8]),    .S(Cout), .Z(normalized[7]));
two2one #(.N(1)) n6  (.A(M[6]),  .B(M[7]),    .S(Cout), .Z(normalized[6]));
two2one #(.N(1)) n5  (.A(M[5]),  .B(M[6]),   .S(Cout), .Z(normalized[5]));
two2one #(.N(1)) n4  (.A(M[4]),  .B(M[5]),    .S(Cout), .Z(normalized[4]));
two2one #(.N(1)) n3  (.A(M[3]),  .B(M[4]),       .S(Cout), .Z(normalized[3]));
two2one #(.N(1)) n2  (.A(M[2]),  .B(M[3]),       .S(Cout), .Z(normalized[2]));
two2one #(.N(1)) n1  (.A(M[1]),  .B(M[2]),       .S(Cout), .Z(normalized[1]));
two2one #(.N(1)) n0  (.A(M[0]),  .B(M[1] | M[0]), .S(Cout), .Z(normalized[0]));

assign Mantissa = normalized[12:0];

endmodule
