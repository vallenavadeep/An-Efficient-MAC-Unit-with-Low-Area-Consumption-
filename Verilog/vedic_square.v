`timescale 1ns/1ps


module sparse_ksa32(
    input [31:0] a, input [31:0] b, input cin,
    output [31:0] sum, output cout
);
wire [31:0] p, g;
assign p = a ^ b;
assign g = a & b;

wire GP0, GG0;
assign GP0 = &p[3:0];
assign GG0 = (g[3]) | (g[2] & p[3]) | (g[1] & p[3] & p[2]) | (g[0] & p[3] & p[2] & p[1]);

wire GP1, GG1;
assign GP1 = &p[7:4];
assign GG1 = (g[7]) | (g[6] & p[7]) | (g[5] & p[7] & p[6]) | (g[4] & p[7] & p[6] & p[5]);

wire GP2, GG2;
assign GP2 = &p[11:8];
assign GG2 = (g[11]) | (g[10] & p[11]) | (g[9] & p[11] & p[10]) | (g[8] & p[11] & p[10] & p[9]);

wire GP3, GG3;
assign GP3 = &p[15:12];
assign GG3 = (g[15]) | (g[14] & p[15]) | (g[13] & p[15] & p[14]) | (g[12] & p[15] & p[14] & p[13]);

wire GP4, GG4;
assign GP4 = &p[19:16];
assign GG4 = (g[19]) | (g[18] & p[19]) | (g[17] & p[19] & p[18]) | (g[16] & p[19] & p[18] & p[17]);

wire GP5, GG5;
assign GP5 = &p[23:20];
assign GG5 = (g[23]) | (g[22] & p[23]) | (g[21] & p[23] & p[22]) | (g[20] & p[23] & p[22] & p[21]);

wire GP6, GG6;
assign GP6 = &p[27:24];
assign GG6 = (g[27]) | (g[26] & p[27]) | (g[25] & p[27] & p[26]) | (g[24] & p[27] & p[26] & p[25]);

wire GP7, GG7;
assign GP7 = &p[31:28];
assign GG7 = (g[31]) | (g[30] & p[31]) | (g[29] & p[31] & p[30]) | (g[28] & p[31] & p[30] & p[29]);

wire P1_0, G1_0;
wire P1_1, G1_1;
wire P1_2, G1_2;
wire P1_3, G1_3;
wire P1_4, G1_4;
wire P1_5, G1_5;
wire P1_6, G1_6;
wire P1_7, G1_7;

assign P1_0 = GP0;
assign G1_0 = GG0;
assign P1_1 = GP1 & GP0;
assign G1_1 = GG1 | (GP1 & GG0);
assign P1_2 = GP2 & GP1;
assign G1_2 = GG2 | (GP2 & GG1);
assign P1_3 = GP3 & GP2;
assign G1_3 = GG3 | (GP3 & GG2);
assign P1_4 = GP4 & GP3;
assign G1_4 = GG4 | (GP4 & GG3);
assign P1_5 = GP5 & GP4;
assign G1_5 = GG5 | (GP5 & GG4);
assign P1_6 = GP6 & GP5;
assign G1_6 = GG6 | (GP6 & GG5);
assign P1_7 = GP7 & GP6;
assign G1_7 = GG7 | (GP7 & GG6);

wire P2_0, G2_0;
wire P2_1, G2_1;
wire P2_2, G2_2;
wire P2_3, G2_3;
wire P2_4, G2_4;
wire P2_5, G2_5;
wire P2_6, G2_6;
wire P2_7, G2_7;

assign P2_0 = P1_0;
assign G2_0 = G1_0;
assign P2_1 = P1_1;
assign G2_1 = G1_1;
assign P2_2 = P1_2 & P1_0;
assign G2_2 = G1_2 | (P1_2 & G1_0);
assign P2_3 = P1_3 & P1_1;
assign G2_3 = G1_3 | (P1_3 & G1_1);
assign P2_4 = P1_4 & P1_2;
assign G2_4 = G1_4 | (P1_4 & G1_2);
assign P2_5 = P1_5 & P1_3;
assign G2_5 = G1_5 | (P1_5 & G1_3);
assign P2_6 = P1_6 & P1_4;
assign G2_6 = G1_6 | (P1_6 & G1_4);
assign P2_7 = P1_7 & P1_5;
assign G2_7 = G1_7 | (P1_7 & G1_5);

wire P3_0, G3_0;
wire P3_1, G3_1;
wire P3_2, G3_2;
wire P3_3, G3_3;
wire P3_4, G3_4;
wire P3_5, G3_5;
wire P3_6, G3_6;
wire P3_7, G3_7;

assign P3_0 = P2_0;
assign G3_0 = G2_0;
assign P3_1 = P2_1;
assign G3_1 = G2_1;
assign P3_2 = P2_2;
assign G3_2 = G2_2;
assign P3_3 = P2_3;
assign G3_3 = G2_3;
assign P3_4 = P2_4 & P2_0;
assign G3_4 = G2_4 | (P2_4 & G2_0);
assign P3_5 = P2_5 & P2_1;
assign G3_5 = G2_5 | (P2_5 & G2_1);
assign P3_6 = P2_6 & P2_2;
assign G3_6 = G2_6 | (P2_6 & G2_2);
assign P3_7 = P2_7 & P2_3;
assign G3_7 = G2_7 | (P2_7 & G2_3);

wire [8:0] BC;
assign BC[0] = cin;
assign BC[1] = G3_0 | (P3_0 & cin);
assign BC[2] = G3_1 | (P3_1 & cin);
assign BC[3] = G3_2 | (P3_2 & cin);
assign BC[4] = G3_3 | (P3_3 & cin);
assign BC[5] = G3_4 | (P3_4 & cin);
assign BC[6] = G3_5 | (P3_5 & cin);
assign BC[7] = G3_6 | (P3_6 & cin);

wire c0_1, c0_2, c0_3;
assign sum[0] = p[0] ^ BC[0];
assign c0_1 = g[0] | (p[0] & BC[0]);
assign sum[1] = p[1] ^ c0_1;
assign c0_2 = g[1] | (p[1] & c0_1);
assign sum[2] = p[2] ^ c0_2;
assign c0_3 = g[2] | (p[2] & c0_2);
assign sum[3] = p[3] ^ c0_3;

wire c1_1, c1_2, c1_3;
assign sum[4] = p[4] ^ BC[1];
assign c1_1 = g[4] | (p[4] & BC[1]);
assign sum[5] = p[5] ^ c1_1;
assign c1_2 = g[5] | (p[5] & c1_1);
assign sum[6] = p[6] ^ c1_2;
assign c1_3 = g[6] | (p[6] & c1_2);
assign sum[7] = p[7] ^ c1_3;

wire c2_1, c2_2, c2_3;
assign sum[8] = p[8] ^ BC[2];
assign c2_1 = g[8] | (p[8] & BC[2]);
assign sum[9] = p[9] ^ c2_1;
assign c2_2 = g[9] | (p[9] & c2_1);
assign sum[10] = p[10] ^ c2_2;
assign c2_3 = g[10] | (p[10] & c2_2);
assign sum[11] = p[11] ^ c2_3;

wire c3_1, c3_2, c3_3;
assign sum[12] = p[12] ^ BC[3];
assign c3_1 = g[12] | (p[12] & BC[3]);
assign sum[13] = p[13] ^ c3_1;
assign c3_2 = g[13] | (p[13] & c3_1);
assign sum[14] = p[14] ^ c3_2;
assign c3_3 = g[14] | (p[14] & c3_2);
assign sum[15] = p[15] ^ c3_3;

wire c4_1, c4_2, c4_3;
assign sum[16] = p[16] ^ BC[4];
assign c4_1 = g[16] | (p[16] & BC[4]);
assign sum[17] = p[17] ^ c4_1;
assign c4_2 = g[17] | (p[17] & c4_1);
assign sum[18] = p[18] ^ c4_2;
assign c4_3 = g[18] | (p[18] & c4_2);
assign sum[19] = p[19] ^ c4_3;

wire c5_1, c5_2, c5_3;
assign sum[20] = p[20] ^ BC[5];
assign c5_1 = g[20] | (p[20] & BC[5]);
assign sum[21] = p[21] ^ c5_1;
assign c5_2 = g[21] | (p[21] & c5_1);
assign sum[22] = p[22] ^ c5_2;
assign c5_3 = g[22] | (p[22] & c5_2);
assign sum[23] = p[23] ^ c5_3;

wire c6_1, c6_2, c6_3;
assign sum[24] = p[24] ^ BC[6];
assign c6_1 = g[24] | (p[24] & BC[6]);
assign sum[25] = p[25] ^ c6_1;
assign c6_2 = g[25] | (p[25] & c6_1);
assign sum[26] = p[26] ^ c6_2;
assign c6_3 = g[26] | (p[26] & c6_2);
assign sum[27] = p[27] ^ c6_3;

wire c7_1, c7_2, c7_3;
assign sum[28] = p[28] ^ BC[7];
assign c7_1 = g[28] | (p[28] & BC[7]);
assign sum[29] = p[29] ^ c7_1;
assign c7_2 = g[29] | (p[29] & c7_1);
assign sum[30] = p[30] ^ c7_2;
assign c7_3 = g[30] | (p[30] & c7_2);
assign sum[31] = p[31] ^ c7_3;

assign cout = G3_7 | (P3_7 & cin);
endmodule

// 16-bit Duplex/symmetry Vedic Square MAC. No CSA compressors are used.
// Unique cross-products are grouped by their lower bit index into 16 Duplex rows.
// Rows are reduced with a balanced binary adder tree; sparse KSA performs final square and MAC additions.
module vedic_square16(input [15:0] A, output [31:0] square);
    wire [31:0] pp_row0;
    assign pp_row0 = ({31'b0, A[0]} << 0) | ({31'b0, (A[0] & A[1])} << 2) | ({31'b0, (A[0] & A[2])} << 3) | ({31'b0, (A[0] & A[3])} << 4) | ({31'b0, (A[0] & A[4])} << 5) | ({31'b0, (A[0] & A[5])} << 6) | ({31'b0, (A[0] & A[6])} << 7) | ({31'b0, (A[0] & A[7])} << 8) | ({31'b0, (A[0] & A[8])} << 9) | ({31'b0, (A[0] & A[9])} << 10) | ({31'b0, (A[0] & A[10])} << 11) | ({31'b0, (A[0] & A[11])} << 12) | ({31'b0, (A[0] & A[12])} << 13) | ({31'b0, (A[0] & A[13])} << 14) | ({31'b0, (A[0] & A[14])} << 15) | ({31'b0, (A[0] & A[15])} << 16);
    wire [31:0] pp_row1;
    assign pp_row1 = ({31'b0, A[1]} << 2) | ({31'b0, (A[1] & A[2])} << 4) | ({31'b0, (A[1] & A[3])} << 5) | ({31'b0, (A[1] & A[4])} << 6) | ({31'b0, (A[1] & A[5])} << 7) | ({31'b0, (A[1] & A[6])} << 8) | ({31'b0, (A[1] & A[7])} << 9) | ({31'b0, (A[1] & A[8])} << 10) | ({31'b0, (A[1] & A[9])} << 11) | ({31'b0, (A[1] & A[10])} << 12) | ({31'b0, (A[1] & A[11])} << 13) | ({31'b0, (A[1] & A[12])} << 14) | ({31'b0, (A[1] & A[13])} << 15) | ({31'b0, (A[1] & A[14])} << 16) | ({31'b0, (A[1] & A[15])} << 17);
    wire [31:0] pp_row2;
    assign pp_row2 = ({31'b0, A[2]} << 4) | ({31'b0, (A[2] & A[3])} << 6) | ({31'b0, (A[2] & A[4])} << 7) | ({31'b0, (A[2] & A[5])} << 8) | ({31'b0, (A[2] & A[6])} << 9) | ({31'b0, (A[2] & A[7])} << 10) | ({31'b0, (A[2] & A[8])} << 11) | ({31'b0, (A[2] & A[9])} << 12) | ({31'b0, (A[2] & A[10])} << 13) | ({31'b0, (A[2] & A[11])} << 14) | ({31'b0, (A[2] & A[12])} << 15) | ({31'b0, (A[2] & A[13])} << 16) | ({31'b0, (A[2] & A[14])} << 17) | ({31'b0, (A[2] & A[15])} << 18);
    wire [31:0] pp_row3;
    assign pp_row3 = ({31'b0, A[3]} << 6) | ({31'b0, (A[3] & A[4])} << 8) | ({31'b0, (A[3] & A[5])} << 9) | ({31'b0, (A[3] & A[6])} << 10) | ({31'b0, (A[3] & A[7])} << 11) | ({31'b0, (A[3] & A[8])} << 12) | ({31'b0, (A[3] & A[9])} << 13) | ({31'b0, (A[3] & A[10])} << 14) | ({31'b0, (A[3] & A[11])} << 15) | ({31'b0, (A[3] & A[12])} << 16) | ({31'b0, (A[3] & A[13])} << 17) | ({31'b0, (A[3] & A[14])} << 18) | ({31'b0, (A[3] & A[15])} << 19);
    wire [31:0] pp_row4;
    assign pp_row4 = ({31'b0, A[4]} << 8) | ({31'b0, (A[4] & A[5])} << 10) | ({31'b0, (A[4] & A[6])} << 11) | ({31'b0, (A[4] & A[7])} << 12) | ({31'b0, (A[4] & A[8])} << 13) | ({31'b0, (A[4] & A[9])} << 14) | ({31'b0, (A[4] & A[10])} << 15) | ({31'b0, (A[4] & A[11])} << 16) | ({31'b0, (A[4] & A[12])} << 17) | ({31'b0, (A[4] & A[13])} << 18) | ({31'b0, (A[4] & A[14])} << 19) | ({31'b0, (A[4] & A[15])} << 20);
    wire [31:0] pp_row5;
    assign pp_row5 = ({31'b0, A[5]} << 10) | ({31'b0, (A[5] & A[6])} << 12) | ({31'b0, (A[5] & A[7])} << 13) | ({31'b0, (A[5] & A[8])} << 14) | ({31'b0, (A[5] & A[9])} << 15) | ({31'b0, (A[5] & A[10])} << 16) | ({31'b0, (A[5] & A[11])} << 17) | ({31'b0, (A[5] & A[12])} << 18) | ({31'b0, (A[5] & A[13])} << 19) | ({31'b0, (A[5] & A[14])} << 20) | ({31'b0, (A[5] & A[15])} << 21);
    wire [31:0] pp_row6;
    assign pp_row6 = ({31'b0, A[6]} << 12) | ({31'b0, (A[6] & A[7])} << 14) | ({31'b0, (A[6] & A[8])} << 15) | ({31'b0, (A[6] & A[9])} << 16) | ({31'b0, (A[6] & A[10])} << 17) | ({31'b0, (A[6] & A[11])} << 18) | ({31'b0, (A[6] & A[12])} << 19) | ({31'b0, (A[6] & A[13])} << 20) | ({31'b0, (A[6] & A[14])} << 21) | ({31'b0, (A[6] & A[15])} << 22);
    wire [31:0] pp_row7;
    assign pp_row7 = ({31'b0, A[7]} << 14) | ({31'b0, (A[7] & A[8])} << 16) | ({31'b0, (A[7] & A[9])} << 17) | ({31'b0, (A[7] & A[10])} << 18) | ({31'b0, (A[7] & A[11])} << 19) | ({31'b0, (A[7] & A[12])} << 20) | ({31'b0, (A[7] & A[13])} << 21) | ({31'b0, (A[7] & A[14])} << 22) | ({31'b0, (A[7] & A[15])} << 23);
    wire [31:0] pp_row8;
    assign pp_row8 = ({31'b0, A[8]} << 16) | ({31'b0, (A[8] & A[9])} << 18) | ({31'b0, (A[8] & A[10])} << 19) | ({31'b0, (A[8] & A[11])} << 20) | ({31'b0, (A[8] & A[12])} << 21) | ({31'b0, (A[8] & A[13])} << 22) | ({31'b0, (A[8] & A[14])} << 23) | ({31'b0, (A[8] & A[15])} << 24);
    wire [31:0] pp_row9;
    assign pp_row9 = ({31'b0, A[9]} << 18) | ({31'b0, (A[9] & A[10])} << 20) | ({31'b0, (A[9] & A[11])} << 21) | ({31'b0, (A[9] & A[12])} << 22) | ({31'b0, (A[9] & A[13])} << 23) | ({31'b0, (A[9] & A[14])} << 24) | ({31'b0, (A[9] & A[15])} << 25);
    wire [31:0] pp_row10;
    assign pp_row10 = ({31'b0, A[10]} << 20) | ({31'b0, (A[10] & A[11])} << 22) | ({31'b0, (A[10] & A[12])} << 23) | ({31'b0, (A[10] & A[13])} << 24) | ({31'b0, (A[10] & A[14])} << 25) | ({31'b0, (A[10] & A[15])} << 26);
    wire [31:0] pp_row11;
    assign pp_row11 = ({31'b0, A[11]} << 22) | ({31'b0, (A[11] & A[12])} << 24) | ({31'b0, (A[11] & A[13])} << 25) | ({31'b0, (A[11] & A[14])} << 26) | ({31'b0, (A[11] & A[15])} << 27);
    wire [31:0] pp_row12;
    assign pp_row12 = ({31'b0, A[12]} << 24) | ({31'b0, (A[12] & A[13])} << 26) | ({31'b0, (A[12] & A[14])} << 27) | ({31'b0, (A[12] & A[15])} << 28);
    wire [31:0] pp_row13;
    assign pp_row13 = ({31'b0, A[13]} << 26) | ({31'b0, (A[13] & A[14])} << 28) | ({31'b0, (A[13] & A[15])} << 29);
    wire [31:0] pp_row14;
    assign pp_row14 = ({31'b0, A[14]} << 28) | ({31'b0, (A[14] & A[15])} << 30);
    wire [31:0] pp_row15;
    assign pp_row15 = ({31'b0, A[15]} << 30);
    wire [31:0] s0_0;
    assign s0_0 = pp_row0 + pp_row1;
    wire [31:0] s0_1;
    assign s0_1 = pp_row2 + pp_row3;
    wire [31:0] s0_2;
    assign s0_2 = pp_row4 + pp_row5;
    wire [31:0] s0_3;
    assign s0_3 = pp_row6 + pp_row7;
    wire [31:0] s0_4;
    assign s0_4 = pp_row8 + pp_row9;
    wire [31:0] s0_5;
    assign s0_5 = pp_row10 + pp_row11;
    wire [31:0] s0_6;
    assign s0_6 = pp_row12 + pp_row13;
    wire [31:0] s0_7;
    assign s0_7 = pp_row14 + pp_row15;
    wire [31:0] s1_0;
    assign s1_0 = s0_0 + s0_1;
    wire [31:0] s1_1;
    assign s1_1 = s0_2 + s0_3;
    wire [31:0] s1_2;
    assign s1_2 = s0_4 + s0_5;
    wire [31:0] s1_3;
    assign s1_3 = s0_6 + s0_7;
    wire [31:0] s2_0;
    assign s2_0 = s1_0 + s1_1;
    wire [31:0] s2_1;
    assign s2_1 = s1_2 + s1_3;
    wire [31:0] square_sum;
    sparse_ksa32 square_final_add(.a(s2_0), .b(s2_1), .cin(1'b0), .sum(square_sum), .cout());
    assign square = square_sum;
endmodule

module vedic_square_mac(input clk, input reset, input enable, input [15:0] A, output reg [31:0] MAC_out);
    wire [31:0] square_value;
    wire [31:0] accumulated_value;
    vedic_square16 u_square(.A(A), .square(square_value));
    sparse_ksa32 accumulator_add(.a(MAC_out), .b(square_value), .cin(1'b0), .sum(accumulated_value), .cout());
    always @(posedge clk) begin
        if (reset) MAC_out <= 32'b0;
        else if (enable) MAC_out <= accumulated_value;
    end
endmodule
