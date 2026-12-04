module demux_tb;

reg I;
reg S0,S1;
wire Y0,Y1,Y2,Y3;

demux dut(
    .I(I),
    .S0(S0),
    .S1(S1),
    .Y0(Y0),
    .Y1(Y1),
    .Y2(Y2),
    .Y3(Y3)
);

initial begin

    $dumpfile("demux.vcd");
    $dumpvars(0,demux_tb);

    $monitor("time = %0t, I = %b, S0 = %b, S1 = %b, Y0 = %b, Y1 = %b, Y2 = %b, Y3 = %b", $time,I,S0,S1,Y0,Y1,Y2,Y3);

    I = 1;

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