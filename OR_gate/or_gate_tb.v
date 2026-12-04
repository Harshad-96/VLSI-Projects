module or_gate_tb;

reg c1;
reg c2;
wire Y;

or_gate dut (
    
    .c1(c1),
    .c2(c2),
    .Y(Y)
);

initial begin

    $dumpfile("or_gate.vcd");
    $dumpvars(0, or_gate_tb);

    $monitor("time = %0t, c1 = %b, c2 = %b, Y = %b", $time, c1, c2, Y);

    c1 = 0;
    c2 = 0;
    #10;

    c1 = 0;
    c2 = 1;
    #10;

    c1 = 1;
    c2 = 0;
    #10;

    c1 = 1;
    c2 = 1;
    
    $finish;
end 
endmodule