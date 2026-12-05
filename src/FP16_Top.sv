
module FP16_Top (
    input CLOCK_50,
    input [3:0] Row,
    input [5:0] KEY,
    output [3:0] Col,
    output [0:6] SEG,
    output [3:0] CAT
);

wire [15:0] number;
wire [3:0] digit;
wire trig;

wire [15:0] A, B, R;
wire [15:0] sum;
wire [15:0] display;

wire [31:0] slow_count;
wire [1:0] sel;
wire [3:0] selected_digit;

wire keypad_reset_n;
assign keypad_reset_n = KEY[0] & KEY[1];

keypad_input #(.DIGITS(4)) input1 (
    .clk(CLOCK_50),
    .reset_n(keypad_reset_n),
    .row(Row),
    .col(Col),
    .out(number),
    .value(digit),
    .trig(trig)
);

FP16_Controller control1 (
    .clk(CLOCK_50),
    .reset_n(KEY[0]),
    .KEY(KEY),
    .number(number),
    .sum(sum),
    .A(A),
    .B(B),
    .R(R),
    .display(display)
);

FP16_Adder adder1 (
    .A(A),
    .B(B),
    .R(sum)
);

clock_ladder #(.WIDTH(32)) clock1 (
    .clk(CLOCK_50),
    .reset(KEY[0]),
    .ladder(slow_count)
);

Controller display_control (
    .MuxRate(slow_count[15]),
    .Reset(KEY[0]),
    .SEL(sel),
    .CAT(CAT)
);

rateMux #(.N(4)) display_mux (
    .SEL(sel),
    .HEX0(display[3:0]),
    .HEX1(display[7:4]),
    .HEX2(display[11:8]),
    .HEX3(display[15:12]),
    .Y(selected_digit)
);

binary2seven decoder1 (
    .HEX(selected_digit),
    .SEG(SEG)
);

endmodule
