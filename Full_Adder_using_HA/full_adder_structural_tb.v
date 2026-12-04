module full_adder_structural_tb;

reg A;
reg B;
reg cin;

wire sum;
wire cout;

full_adder_structural dut (
    .A(A),
    .B(B),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin

    $dumpfile("full_adder_stuctural.vcd");
    $dumpvars(0,full_adder_structural_tb);

    $monitor("time = %0t, A = %b, B = %b, cin = %b, sum = %b, cout = %b",$time, A, B, cin, sum, cout);

    A = 0; B = 0; cin = 0;
    #10;

    A = 0; B = 0; cin = 1;
    #10;

    A = 0; B = 1; cin = 0;
    #10;

    A = 0; B = 1; cin = 1;
    #10;

    A = 1; B = 0; cin = 0;
    #10;

    A = 1; B = 0; cin = 1;
    #10;

    A = 1; B = 1; cin = 0;
    #10;

    A = 1; B = 1; cin = 1;
    #10;

    $finish;

    end 
endmodule