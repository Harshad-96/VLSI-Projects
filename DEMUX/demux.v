module demux(
    input I,
    input S0,S1,
    output reg Y0,Y1,Y2,Y3
);

always @(*) begin

    Y0 = 0;
    Y1 = 0;
    Y2 = 0;
    Y3 = 0;

    case({S1,S0})

        2'b00: Y0 = I;
        2'b01: Y1 = I;
        2'b10: Y2 = I;
        2'b11: Y3 = I;
    endcase
end
endmodule