module encoder_tb;

reg [3:0] D;
wire [1:0] Y;

encoder dut(
    .D(D),
    .Y(Y)
);

initial begin

    $dumpfile("encoder.vcd");
    $dumpvars(0,encoder_tb);

    $monitor("time = %0t, D = %b, Y = %b",$time,D,Y);

    D = 4'b0001;
    #10;
    D = 4'b0010;
    #10;
    D = 4'b0100;
    #10;
    D = 4'b1000;
    #10;
    D = 4'b0101;
    #10;

    $finish;
end
endmodule