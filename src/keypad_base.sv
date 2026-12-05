module keypad_base( // Depends: clock_div, keypad_fsm, keypad_decoder
	input clk,
	input [3:0] row,
	input reset_n,
	output [3:0] col,
	output [3:0] value,
	output valid,
	// Debug
	output slow_clock,
	output sense,
	output valid_digit,
	output [3:0] inv_row
);

	assign inv_row = ~row;

		clock_div #(.DIV(100000)) keypad_clock_divider(
			.clk(clk),
			.reset(~reset_n),
			.clk_out(slow_clock)
		);

		keypad_fsm keypad_fsm(
			.clk(slow_clock),
         .reset_n(reset_n),
			.row(inv_row),
			.col(col),
			.sense(sense)
		);
		
		keypad_decoder #(.BASE(16)) keypad_key_decoder(
			.row(inv_row),
			.col(col),
			.value(value),
			.valid(valid_digit)
		);
	
	assign valid = valid_digit && sense;
	
endmodule
