module adder(
    input A,
    input B,
    output s1,
    output c1
);
 
assign s1 = A ^ B;
assign c1 = A & B;

endmodule