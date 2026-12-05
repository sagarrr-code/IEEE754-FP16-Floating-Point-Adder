
module FP16_Controller (
    input clk,
    input reset_n,
    input [5:0] KEY,
    input [15:0] number,
    input [15:0] sum,
    output reg [15:0] A,
    output reg [15:0] B,
    output reg [15:0] R,
    output reg [15:0] display
);

reg [5:0] old_key;
reg [15:0] old_number;

always @(posedge clk or negedge reset_n)
begin
    if (!reset_n)
    begin
        A <= 16'b0;
        B <= 16'b0;
        R <= 16'b0;
        display <= 16'b0;
        old_key <= 6'b111111;
        old_number <= 16'b0;
    end
    else
    begin
        old_key <= KEY;
        old_number <= number;

        if (old_key[2] && !KEY[2])
        begin
            A <= number;
            display <= number;
        end
        
        else if (old_key[3] && !KEY[3])
        begin
            B <= number;
            display <= number;
        end
        
        else if (old_key[4] && !KEY[4])
        begin
            R <= sum;
            display <= sum;
        end

        else if (number != old_number)
        begin
            display <= number;
        end
    end
end

endmodule
