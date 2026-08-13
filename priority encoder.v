module priority_encoder (
    input  [3:0] I,
    output reg [1:0] Y,
    output reg VALID
);

always @(*) begin

    if (I[3] == 1'b1) begin
        Y = 2'b11;
        VALID = 1'b1;
    end

    else if (I[2] == 1'b1) begin
        Y = 2'b10;
        VALID = 1'b1;
    end

    else if (I[1] == 1'b1) begin
        Y = 2'b01;
        VALID = 1'b1;
    end

    else if (I[0] == 1'b1) begin
        Y = 2'b00;
        VALID = 1'b1;
    end

    else begin
        Y = 2'b00;
        VALID = 1'b0;
    end

end

endmodule