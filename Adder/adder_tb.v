module adder_tb;

reg A;
reg B;
wire s1;
wire c1;

adder dut (
    .A(A),
    .B(B),
    .s1(s1),
    .c1(c1)
);

initial begin

    $dumpfile("adder.vcd");
    $dumpvars(0,adder_tb);

    $monitor("time = %0t, A = %b, B = %b, sum = %b, carry = %b",$time,A,B,s1,c1);

    A = 0;
    B = 0;

    #10;

    A = 0;
    B = 1;
    
    #10;

    A = 1;
    B = 0;

    #10;

    A = 1;
    B = 1;

    $finish;
end 
endmodule
