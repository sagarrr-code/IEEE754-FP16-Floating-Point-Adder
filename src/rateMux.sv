module rateMux #(parameter N = 4)
(
    input [1:0] SEL,
    input [N-1:0] HEX0, HEX1, HEX2, HEX3,
    output reg [N-1:0] Y
);

always @(*) begin
    case (SEL)
        2'b00: Y = HEX0;
        2'b01: Y = HEX1;
        2'b10: Y = HEX2;
        2'b11: Y = HEX3;
        default: Y = 0;
    endcase
end

endmodule