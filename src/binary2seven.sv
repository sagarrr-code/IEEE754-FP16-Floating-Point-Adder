//HEX to seven-segment decoder. Active low output.
module binary2seven (
    input [3:0] HEX,
    output logic [0:6] SEG
);
    always_comb begin
        case (HEX)
		  4'h0: SEG=7'b1111110; //0
        4'h1: SEG=7'b0110000; //1
        4'h2: SEG=7'b1101101; //2
        4'h3: SEG=7'b1111001; //3
        4'h4: SEG=7'b0110011; //4
        4'h5: SEG=7'b1011011; //5
        4'h6: SEG=7'b1011111; //6
        4'h7: SEG=7'b1110000; //7
        4'h8: SEG=7'b1111111; //8
        4'h9: SEG=7'b1110011; //9
        4'hA: SEG=7'b1110111; //A
        4'hb: SEG=7'b0011111; //b
        4'hC: SEG=7'b1001110; //C
        4'hd: SEG=7'b0111101; //d
        4'hE: SEG=7'b1001111; //E
        4'hF: SEG=7'b1000111; //F
        default: SEG=7'b0000000;
		     
            
        endcase
    end
endmodule