
`timescale 1ns/1ps
`include "vedic_square.v"

module vedic_square_mac_tb;

reg clk, reset, enable;
reg [15:0] A;

wire [31:0] MAC_out;
wire [31:0] A_squared;

assign A_squared = A * A;

vedic_square_mac uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .A(A),
    .MAC_out(MAC_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("vedic_square_mac.vcd");
    $dumpvars(0, vedic_square_mac_tb);

    $display("Time\tA\tA_squared\tMAC_out");

    reset = 1;
    enable = 0;
    A = 0;

    #10;
    reset = 0;

    enable = 1;
    A = 16'd5;
    #10;
    $display("%0t\t%0d\t%0d\t\t%0d",
             $time, A, A_squared, MAC_out);

    A = 16'd4;
    #10;
    $display("%0t\t%0d\t%0d\t\t%0d",
             $time, A, A_squared, MAC_out);

    A = 16'd10;
    #10;
    $display("%0t\t%0d\t%0d\t\t%0d",
             $time, A, A_squared, MAC_out);

    A = 16'd7;
    #10;
    $display("%0t\t%0d\t%0d\t\t%0d",
             $time, A, A_squared, MAC_out);

    enable = 0;
    #10;

    reset = 1;
    #10;

    $finish;

end

endmodule
