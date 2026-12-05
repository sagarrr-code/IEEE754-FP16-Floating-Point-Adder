

module tb_FP16_Adder;

logic [15:0] A, B;
wire [15:0] R;

FP16_Adder DUT (
    .A(A),
    .B(B),
    .R(R)
);

initial begin

    // Test 1: 3.75 + 5.125
    A = 16'h4380;
    B = 16'h4520;
    #10;

    if (R === 16'h4870)
        $display("PASS: Test 1, R = %h", R);
    else
        $display("FAIL: Test 1, Expected 4870, Got %h", R);

    // Test 2: 9.5 + 0.5625
    A = 16'h48C0;
    B = 16'h3880;
    #10;

    if (R === 16'h4908)
        $display("PASS: Test 2, R = %h", R);
    else
        $display("FAIL: Test 2, Expected 4908, Got %h", R);

    // Test 3: 6.25 + 3.375
    A = 16'h4640;
    B = 16'h42C0;
    #10;

    if (R === 16'h48D0)
        $display("PASS: Test 3, R = %h", R);
    else
        $display("FAIL: Test 3, Expected 48D0, Got %h", R);

    // Test 4: 15.5 + 1.125
    A = 16'h4BC0;
    B = 16'h3C80;
    #10;

    if (R === 16'h4C28)
        $display("PASS: Test 4, R = %h", R);
    else
        $display("FAIL: Test 4, Expected 4C28, Got %h", R);

    // Test 5: 7.75 + 2.35
    A = 16'h47C0;
    B = 16'h40B3;
    #10;

    if (R === 16'h490D)
        $display("PASS: Test 5, R = %h", R);
    else
        $display("FAIL: Test 5, Expected 490D, Got %h", R);

    $display("Testing Complete");
    $finish;

end

endmodule
