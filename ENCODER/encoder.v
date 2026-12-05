module encoder(
    input [3:0] D,
    output reg [1:0] Y 
);

always @(*) begin

    Y = 2'b00;

    if (D == 4'b1000) begin

        Y = 2'b11;
    end else if (D == 4'b0100) begin

        Y = 2'b10;
    end else if (D == 4'b0010) begin

        Y = 2'b01;
    end else if (D == 4'b0001) begin

        Y = 2'b00;
    end else begin

        Y = 2'bxx;
end
end
endmodule