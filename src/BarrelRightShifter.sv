
module BarrelRightShifter #(
    parameter N = 14, 
    parameter S = 5    
)(
    input  logic [N-1:0] M,
    input  logic [S-1:0] Shift,
    output logic [N-1:0] Y
);

logic [N-1:0] row16, row8, row4, row2;

// Row Shift[4]: shift right by 16
two2one #(.N(1)) s16_13 (.A(M[13]), .B(1'b0), .S(Shift[4]), .Z(row16[13]));
two2one #(.N(1)) s16_12 (.A(M[12]), .B(1'b0), .S(Shift[4]), .Z(row16[12]));
two2one #(.N(1)) s16_11 (.A(M[11]), .B(1'b0), .S(Shift[4]), .Z(row16[11]));
two2one #(.N(1)) s16_10 (.A(M[10]), .B(1'b0), .S(Shift[4]), .Z(row16[10]));
two2one #(.N(1)) s16_9  (.A(M[9]),  .B(1'b0), .S(Shift[4]), .Z(row16[9]));
two2one #(.N(1)) s16_8  (.A(M[8]),  .B(1'b0), .S(Shift[4]), .Z(row16[8]));
two2one #(.N(1)) s16_7  (.A(M[7]),  .B(1'b0), .S(Shift[4]), .Z(row16[7]));
two2one #(.N(1)) s16_6  (.A(M[6]),  .B(1'b0), .S(Shift[4]), .Z(row16[6]));
two2one #(.N(1)) s16_5  (.A(M[5]),  .B(1'b0), .S(Shift[4]), .Z(row16[5]));
two2one #(.N(1)) s16_4  (.A(M[4]),  .B(1'b0), .S(Shift[4]), .Z(row16[4]));
two2one #(.N(1)) s16_3  (.A(M[3]),  .B(1'b0), .S(Shift[4]), .Z(row16[3]));
two2one #(.N(1)) s16_2  (.A(M[2]),  .B(1'b0), .S(Shift[4]), .Z(row16[2]));
two2one #(.N(1)) s16_1  (.A(M[1]),  .B(1'b0), .S(Shift[4]), .Z(row16[1]));
two2one #(.N(1)) s16_0  (.A(M[0]),  .B(|M),   .S(Shift[4]), .Z(row16[0]));

// Row Shift[3]: shift right by 8
two2one #(.N(1)) s8_13 (.A(row16[13]), .B(1'b0),.S(Shift[3]), .Z(row8[13]));
two2one #(.N(1)) s8_12 (.A(row16[12]), .B(1'b0),.S(Shift[3]), .Z(row8[12]));
two2one #(.N(1)) s8_11 (.A(row16[11]), .B(1'b0),.S(Shift[3]), .Z(row8[11]));
two2one #(.N(1)) s8_10 (.A(row16[10]), .B(1'b0),.S(Shift[3]), .Z(row8[10]));
two2one #(.N(1)) s8_9  (.A(row16[9]),  .B(1'b0), .S(Shift[3]), .Z(row8[9]));
two2one #(.N(1)) s8_8  (.A(row16[8]),  .B(1'b0), .S(Shift[3]), .Z(row8[8]));
two2one #(.N(1)) s8_7  (.A(row16[7]),  .B(1'b0), .S(Shift[3]), .Z(row8[7]));
two2one #(.N(1)) s8_6  (.A(row16[6]),  .B(1'b0),.S(Shift[3]), .Z(row8[6]));
two2one #(.N(1)) s8_5  (.A(row16[5]),  .B(row16[13]), .S(Shift[3]), .Z(row8[5]));
two2one #(.N(1)) s8_4  (.A(row16[4]),  .B(row16[12]), .S(Shift[3]), .Z(row8[4]));
two2one #(.N(1)) s8_3  (.A(row16[3]),  .B(row16[11]), .S(Shift[3]), .Z(row8[3]));
two2one #(.N(1)) s8_2  (.A(row16[2]),  .B(row16[10]), .S(Shift[3]), .Z(row8[2]));
two2one #(.N(1)) s8_1  (.A(row16[1]),  .B(row16[9]),  .S(Shift[3]), .Z(row8[1]));
two2one #(.N(1)) s8_0  (.A(row16[0]),  .B(|row16[8:0]), .S(Shift[3]), .Z(row8[0]));

// Row Shift[2]: shift right by 4
two2one #(.N(1)) s4_13 (.A(row8[13]), .B(1'b0),.S(Shift[2]), .Z(row4[13]));
two2one #(.N(1)) s4_12 (.A(row8[12]), .B(1'b0),.S(Shift[2]), .Z(row4[12]));
two2one #(.N(1)) s4_11 (.A(row8[11]), .B(1'b0),.S(Shift[2]), .Z(row4[11]));
two2one #(.N(1)) s4_10 (.A(row8[10]), .B(1'b0),.S(Shift[2]), .Z(row4[10]));
two2one #(.N(1)) s4_9  (.A(row8[9]),  .B(row8[13]), .S(Shift[2]), .Z(row4[9]));
two2one #(.N(1)) s4_8  (.A(row8[8]),  .B(row8[12]), .S(Shift[2]), .Z(row4[8]));
two2one #(.N(1)) s4_7  (.A(row8[7]),  .B(row8[11]), .S(Shift[2]), .Z(row4[7]));
two2one #(.N(1)) s4_6  (.A(row8[6]),  .B(row8[10]), .S(Shift[2]), .Z(row4[6]));
two2one #(.N(1)) s4_5  (.A(row8[5]),  .B(row8[9]),  .S(Shift[2]), .Z(row4[5]));
two2one #(.N(1)) s4_4  (.A(row8[4]),  .B(row8[8]),  .S(Shift[2]), .Z(row4[4]));
two2one #(.N(1)) s4_3  (.A(row8[3]),  .B(row8[7]),  .S(Shift[2]), .Z(row4[3]));
two2one #(.N(1)) s4_2  (.A(row8[2]),  .B(row8[6]),  .S(Shift[2]), .Z(row4[2]));
two2one #(.N(1)) s4_1  (.A(row8[1]),  .B(row8[5]),  .S(Shift[2]), .Z(row4[1]));
two2one #(.N(1)) s4_0  (.A(row8[0]),  .B(|row8[4:0]), .S(Shift[2]), .Z(row4[0]));

// Row Shift[1]: shift right by 2
two2one #(.N(1)) s2_13 (.A(row4[13]), .B(1'b0),.S(Shift[1]), .Z(row2[13]));
two2one #(.N(1)) s2_12 (.A(row4[12]), .B(1'b0),.S(Shift[1]), .Z(row2[12]));
two2one #(.N(1)) s2_11 (.A(row4[11]), .B(row4[13]), .S(Shift[1]), .Z(row2[11]));
two2one #(.N(1)) s2_10 (.A(row4[10]), .B(row4[12]), .S(Shift[1]), .Z(row2[10]));
two2one #(.N(1)) s2_9  (.A(row4[9]),  .B(row4[11]), .S(Shift[1]), .Z(row2[9]));
two2one #(.N(1)) s2_8  (.A(row4[8]),  .B(row4[10]), .S(Shift[1]), .Z(row2[8]));
two2one #(.N(1)) s2_7  (.A(row4[7]),  .B(row4[9]),  .S(Shift[1]), .Z(row2[7]));
two2one #(.N(1)) s2_6  (.A(row4[6]),  .B(row4[8]),  .S(Shift[1]), .Z(row2[6]));
two2one #(.N(1)) s2_5  (.A(row4[5]),  .B(row4[7]),  .S(Shift[1]), .Z(row2[5]));
two2one #(.N(1)) s2_4  (.A(row4[4]),  .B(row4[6]),.S(Shift[1]), .Z(row2[4]));
two2one #(.N(1)) s2_3  (.A(row4[3]),  .B(row4[5]),  .S(Shift[1]), .Z(row2[3]));
two2one #(.N(1)) s2_2  (.A(row4[2]),  .B(row4[4]),  .S(Shift[1]), .Z(row2[2]));
two2one #(.N(1)) s2_1  (.A(row4[1]),  .B(row4[3]),  .S(Shift[1]), .Z(row2[1]));
two2one #(.N(1)) s2_0  (.A(row4[0]),  .B(|row4[2:0]), .S(Shift[1]), .Z(row2[0]));

// Row Shift[0]: shift right by 1
two2one #(.N(1)) s1_13 (.A(row2[13]), .B(1'b0), .S(Shift[0]), .Z(Y[13]));
two2one #(.N(1)) s1_12 (.A(row2[12]), .B(row2[13]),.S(Shift[0]), .Z(Y[12]));
two2one #(.N(1)) s1_11 (.A(row2[11]), .B(row2[12]), .S(Shift[0]), .Z(Y[11]));
two2one #(.N(1)) s1_10 (.A(row2[10]), .B(row2[11]),.S(Shift[0]), .Z(Y[10]));
two2one #(.N(1)) s1_9  (.A(row2[9]),  .B(row2[10]), .S(Shift[0]), .Z(Y[9]));
two2one #(.N(1)) s1_8  (.A(row2[8]),  .B(row2[9]),  .S(Shift[0]), .Z(Y[8]));
two2one #(.N(1)) s1_7  (.A(row2[7]),  .B(row2[8]),  .S(Shift[0]), .Z(Y[7]));
two2one #(.N(1)) s1_6  (.A(row2[6]),  .B(row2[7]), .S(Shift[0]), .Z(Y[6]));
two2one #(.N(1)) s1_5  (.A(row2[5]),  .B(row2[6]),  .S(Shift[0]), .Z(Y[5]));
two2one #(.N(1)) s1_4  (.A(row2[4]),  .B(row2[5]),  .S(Shift[0]), .Z(Y[4]));
two2one #(.N(1)) s1_3  (.A(row2[3]),  .B(row2[4]),  .S(Shift[0]), .Z(Y[3]));
two2one #(.N(1)) s1_2  (.A(row2[2]),  .B(row2[3]),  .S(Shift[0]), .Z(Y[2]));
two2one #(.N(1)) s1_1  (.A(row2[1]),  .B(row2[2]),  .S(Shift[0]), .Z(Y[1]));
two2one #(.N(1)) s1_0  (.A(row2[0]),  .B(row2[1] | row2[0]), .S(Shift[0]), .Z(Y[0]));

endmodule
