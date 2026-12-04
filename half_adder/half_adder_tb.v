module adder_tb;

reg s1;
reg cin;
wire sum;
wire c2;

adder dut (
    .s1(s1),
    .cin(cin),
    .sum(sum),
    .c2(c2)
);

initial begin

    $dumpfile("adder.vcd");
    $dumpvars(0,adder_tb);

    $monitor("time = %0t, s1 = %b, cin = %b, sum = %b, c2 = %b",$time,s1,cin,sum,c2);

    s1 = 0;
    cin = 0;

    #10;

    s1 = 0;
    cin = 1;
    
    #10;

    s1 = 1;
    cin = 0;

    #10;

    s1 = 1;
    cin = 1;

    $finish;
end 
endmodule
