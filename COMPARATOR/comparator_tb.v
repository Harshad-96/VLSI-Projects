module comparator_tb;

reg [3:0] A,B;
wire G,E,L;

comparator dut(
    .A(A),
    .B(B),
    .G(G),
    .E(E),
    .L(L)
);

initial begin 

    $dumpfile("comparator.vcd");
    $dumpvars(0,comparator_tb);

    $monitor("time = %0t, A = %b, B = %b, G = %b, E = %b, L = %b",$time,A,B,G,E,L);

    A = 4'b1010; B = 4'b0101;
    #10;

    A = 4'b0110; B = 4'b0110;
    #10;

    A = 4'b0101; B = 4'b1010;
    #10;

    $finish;
end 
endmodule