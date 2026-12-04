module half_adder(
    input s1,
    input cin,
    output sum,
    output c2
);
 
assign sum = s1 ^ cin;
assign c2 = s1 & cin;

endmodule