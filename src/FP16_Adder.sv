
module FP16_Adder (
    input [15:0] A,B,
    output [15:0] R
);


wire [4:0] EA, EB;
wire [9:0] MA, MB;

assign EA=A[14:10];
assign EB=B[14:10];

assign MA=A[9:0];
assign MB=B[9:0];


wire [4:0] Diff;
wire Cout;

ModularExponentSubtractor expSub (
    .EA(EA),
    .EB(EB),
    .Diff(Diff),
    .Cout(Cout)
);


wire [9:0] selectedMantissa;

two2one #(.N(10)) shifterMUX (
    .A(MA),
    .B(MB),
    .S(Cout),
    .Z(selectedMantissa)
);


wire [13:0] M;

assign M = {1'b1,selectedMantissa, 3'b000};

wire [13:0] shiftedMantissa;

BarrelRightShifter shifter (
    .M(M),
    .Shift(Diff),
    .Y(shiftedMantissa)
);


wire [9:0] adderMantissa;

two2one #(.N(10)) adderMUX (
    .A(MB),
    .B(MA),
    .S(Cout),
    .Z(adderMantissa)
);

wire [13:0] M2;

assign M2 = {1'b1, adderMantissa, 3'b000};


wire [13:0] mantissaSum;
wire carryOut;

CarryLookAheadAdder #(.N(14)) CLA (
    .A(shiftedMantissa),
    .B(M2),
    .R(mantissaSum),
    .Cout(carryOut)
);


wire [12:0] normalizedMantissa;

MantissaNormalizer normalizer (
    .M(mantissaSum),
    .Cout(carryOut),
    .Mantissa(normalizedMantissa)
);


wire [9:0] fraction;
wire roundUp;
wire [10:0] roundedMantissa;
wire roundCarry;
wire [9:0] finalMantissa;

assign fraction=normalizedMantissa[12:3];

assign roundUp=normalizedMantissa[2] &
    (normalizedMantissa[1] |
     normalizedMantissa[0] |
     normalizedMantissa[3]);

assign roundedMantissa = {1'b0,fraction}+roundUp;

assign finalMantissa=roundedMantissa[9:0];
assign roundCarry=roundedMantissa[10];


wire [4:0] selectedExponent;

two2one #(.N(5)) exponentMUX (
    .A(EB),
    .B(EA),
    .S(Cout),
    .Z(selectedExponent)
);


wire [4:0] expAfterCarry;
wire [4:0] finalExponent;

ControlledExponentIncrementor expIncrement (
    .select(carryOut),
    .E(selectedExponent),
    .out(expAfterCarry)
);

ControlledExponentIncrementor roundIncrement (
    .select(roundCarry),
    .E(expAfterCarry),
    .out(finalExponent)
);


assign R = ((expAfterCarry==5'd31) ||
            (finalExponent==5'd31)) ?
            16'h7C00 :
            {1'b0, finalExponent,finalMantissa};

endmodule
