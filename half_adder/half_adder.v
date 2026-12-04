module half_adder(
    input s1,
    input cin,
    output sum,
    output c2
);
 
assign sum = A ^ B;
assign cin = A & B;

endmodule