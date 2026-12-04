module full_adder_tb;

reg A;
reg B;
reg C;
wire sum;
wire carry;

full_adder dut(
    .A(A),
    .B(B),
    .C(C),
    .sum(sum),
    .carry(carry)
);

initial begin

    $dumpfile("full_adder.vcd");
    $dumpvars(0,full_adder_tb);

    $monitor("time = %0t, A = %b, B = %b, C = %b, SUM = %b, CARRY = %b",$time, A, B, C, sum, carry);

    A = 0;
    B = 0;
    C = 0;

    #10
    A = 0;
    B = 0;
    C = 1;

    #10
    A = 0;
    B = 1;
    C = 0;

    #10
    A = 0;
    B = 1;
    C = 1;

    #10
    A = 1;
    B = 0;
    C = 0;

    #10
    A = 1;
    B = 0;
    C = 1;

    #10
    A = 1;
    B = 1;
    C = 0;

    #10  
    A = 1;
    B = 1;
    C = 1;

end 
endmodule

      