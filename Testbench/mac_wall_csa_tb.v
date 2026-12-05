
`timescale 1ns/1ps
`include "mac_wall_csa.v"

module mac_1_tb;

reg clk;
reg reset;
reg enable;
reg [15:0] A;
reg [15:0] B;

wire [31:0] MAC_out;

mac_1 DUT (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .A(A),
    .B(B),
    .MAC_out(MAC_out)
);

initial begin
    $dumpfile("mac_1.vcd");
    $dumpvars(0, mac_1_tb);
end

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    enable = 0;
    A = 0;
    B = 0;

    #10;
    reset = 0;
    enable = 1;

    A = 16'd5;
    B = 16'd3;
    #10;
    $display("A=%d B=%d MAC_out=%d", A, B, MAC_out);

    A = 16'd4;
    B = 16'd2;
    #10;
    $display("A=%d B=%d MAC_out=%d", A, B, MAC_out);

    A = 16'd10;
    B = 16'd5;
    #10;
    $display("A=%d B=%d MAC_out=%d", A, B, MAC_out);

    A = 16'd7;
    B = 16'd6;
    #10;
    $display("A=%d B=%d MAC_out=%d", A, B, MAC_out);

    enable = 0;
    #10;

    reset = 1;
    #10;

    $finish;

end

endmodule
