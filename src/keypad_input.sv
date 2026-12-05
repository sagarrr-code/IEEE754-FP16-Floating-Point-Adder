
module keypad_input // Depends: keypad_base(clock_div, keypad_fsm, keypad_decoder), shift_reg
#( 
	parameter DIGITS = 4
)
( 
	input clk,
	input reset_n,
	input [3:0] row,
	output [3:0] col,
	output [(DIGITS*4)-1:0] out,
	// Debug
	output [3:0] value,
	output trig	
);

keypad_base keypad_base(
	.clk(clk),
        .reset_n(reset_n),
	.row(row),
	.col(col),
	.value(value),
	.valid(trig)
);

shift_reg #(.COUNT(DIGITS)) shift_reg(
	.trig(trig),
        .reset(reset_n),
	.in(value),
         .dir(1'b0),
	.out(out)
	
);
endmodule
