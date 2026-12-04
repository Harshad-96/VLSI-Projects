module mux4_1_tb;

reg I0,I1,I2,I3;
reg S0,S1;
wire Y;

mux4_1 dut (
    .I0(I0),
    .I1(I1),
    .I2(I2),
    .I3(I3),
    .S0(S0),
    .S1(S1),
    .Y(Y)
);

initial begin

    $dumpfile("mux4_1.vcd");
    $dumpvars(0,mux4_1_tb);

    $monitor("time = %0t, I0 = %b, I1 = %b, I2 = %b, I3 = %b, S0 = %b, S1 = %b, Y = %b",$time,I0,I1,I2,I3,S0,S1,Y);

    I0 = 1; I1 = 0; I2 = 1; I3 = 0;

    S0 = 0; S1 = 0;
    #10;
    
    S0 = 0; S1 = 1;
    #10;

    S0 = 1; S1 = 0;
    #10;

    S0 = 1; S1 = 1;
    #10;

    $finish;
end 
endmodule