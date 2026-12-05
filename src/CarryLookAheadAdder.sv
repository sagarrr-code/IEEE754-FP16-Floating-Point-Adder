
module CarryLookAheadAdder #(parameter N = 14)
(
    input [N-1:0] A, B,
    output [N-1:0] R,
    output Cout
);

wire [N:0] C;
wire [N-1:0] G, P, SUM;

assign C[0] = 1'b0;

// Create the Full Adders
genvar i;
generate
    for (i=0; i<N; i=i+1)
    begin: FullAdderFor
        FAbehavSV FullAdder_inst (
            .ai(A[i]),
            .bi(B[i]),
            .cini(C[i]),
            .si(SUM[i]),
            .couti()
        );
    end
endgenerate

genvar j;
generate
    for (j=0; j<N; j=j+1)
    begin: TermGenerator
        assign G[j] = A[j] & B[j];
        assign P[j] = A[j] | B[j];
        assign C[j+1] = G[j] | (P[j] & C[j]);
    end
endgenerate

assign R = SUM;
assign Cout = C[N];

endmodule
