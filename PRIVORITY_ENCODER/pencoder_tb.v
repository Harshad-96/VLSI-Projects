module pencoder_tb;

reg [3:0] D;
wire [1:0] Y;

pencoder dut(
    .D(D),
    .Y(Y)
);

initial begin

    $dumpfile("pencoder.vcd");
    $dumpvars(0,pencoder_tb);

    $monitor("time = %0t, D = %b, Y = %b",$time,D,Y);

    D = 4'b1111;
    #10;

    D = 4'b0010;
    #10;

    D = 4'b0100;
    #10;

    D = 4'b0110;
    #10;

    $finish;
end
endmodule