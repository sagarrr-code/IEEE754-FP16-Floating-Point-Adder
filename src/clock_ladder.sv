module clock_ladder #(parameter WIDTH=32)(
    input clk,reset,
    output [WIDTH-1:0] ladder
);

reg [WIDTH-1:0] count;
wire [WIDTH-1:0] nextcount;

always_ff @(posedge clk or negedge reset)
begin
    if(!reset)
        count<=0;
    else
        count<=nextcount;
end

assign nextcount=count+1;
assign ladder=count;

endmodule