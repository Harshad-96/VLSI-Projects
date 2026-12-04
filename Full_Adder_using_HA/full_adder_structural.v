module full_adder_structural(
    input A,
    input B,
    input cin,
    output sum,
    output cout
);

wire s1;
wire c1;
wire c2;

adder HA1(
    .A(A),
    .B(B),
    .s1(s1),
    .c1(c1)
);

half_adder HA2(
    .s1(s1),
    .cin(cin),
    .sum(sum),
    .c2(c2)
);

or_gate OR(
    .c1(c1),
    .c2(c2),
    .Y(cout)
);

endmodule