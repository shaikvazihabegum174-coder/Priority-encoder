`timescale 1ns/1ps

module priority_encoder_tb;

reg [3:0] I;

wire [1:0] Y;
wire VALID;

priority_encoder uut (
    .I(I),
    .Y(Y),
    .VALID(VALID)
);

initial begin

    $monitor(
        "Time=%0t | I=%b | Y=%b | VALID=%b",
        $time, I, Y, VALID
    );

    // No input
    I = 4'b0000;
    #10;

    // I0 has priority
    I = 4'b0001;
    #10;

    // I1 has priority
    I = 4'b0010;
    #10;

    // I2 has priority
    I = 4'b0100;
    #10;

    // I3 has highest priority
    I = 4'b1000;
    #10;

    // I3 and I1 are HIGH
    // I3 should win
    I = 4'b1010;
    #10;

    // I2, I1 and I0 are HIGH
    // I2 should win
    I = 4'b0111;
    #10;

    // All inputs HIGH
    // I3 should win
    I = 4'b1111;
    #10;

    $display("---------------------------------------");
    $display(" PRIORITY ENCODER TEST COMPLETED");
    $display("---------------------------------------");

    $finish;

end

endmodule