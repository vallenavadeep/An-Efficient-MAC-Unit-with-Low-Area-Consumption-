`timescale 1ns/1ps

module half_adder(input x, input y, output su, output carry);
assign su = x ^ y;
assign carry = x & y;
endmodule

module full_adder(input p, input q, input r, output sum_in, output c_out);
assign sum_in = p ^ q ^ r;
assign c_out = (p & q) | (q & r) | (r & p);
endmodule

module csa8_stage1(input [7:0] a, input [7:0] b, input [7:0] c, output [7:0] sum, output [7:0] carry);
wire [7:0] carry_raw;
full_adder fa0(.p(a[0]), .q(b[0]), .r(c[0]), .sum_in(sum[0]), .c_out(carry_raw[0]));
full_adder fa1(.p(a[1]), .q(b[1]), .r(c[1]), .sum_in(sum[1]), .c_out(carry_raw[1]));
full_adder fa2(.p(a[2]), .q(b[2]), .r(c[2]), .sum_in(sum[2]), .c_out(carry_raw[2]));
full_adder fa3(.p(a[3]), .q(b[3]), .r(c[3]), .sum_in(sum[3]), .c_out(carry_raw[3]));
full_adder fa4(.p(a[4]), .q(b[4]), .r(c[4]), .sum_in(sum[4]), .c_out(carry_raw[4]));
full_adder fa5(.p(a[5]), .q(b[5]), .r(c[5]), .sum_in(sum[5]), .c_out(carry_raw[5]));
full_adder fa6(.p(a[6]), .q(b[6]), .r(c[6]), .sum_in(sum[6]), .c_out(carry_raw[6]));
full_adder fa7(.p(a[7]), .q(b[7]), .r(c[7]), .sum_in(sum[7]), .c_out(carry_raw[7]));
assign carry = {carry_raw[6:0], 1'b0};
endmodule

module csa8_stage2(input [7:0] a, input [7:0] b, input [7:0] c, output [7:0] sum, output [7:0] carry);
wire [7:0] carry_raw;
full_adder fa0(.p(a[0]), .q(b[0]), .r(c[0]), .sum_in(sum[0]), .c_out(carry_raw[0]));
full_adder fa1(.p(a[1]), .q(b[1]), .r(c[1]), .sum_in(sum[1]), .c_out(carry_raw[1]));
full_adder fa2(.p(a[2]), .q(b[2]), .r(c[2]), .sum_in(sum[2]), .c_out(carry_raw[2]));
full_adder fa3(.p(a[3]), .q(b[3]), .r(c[3]), .sum_in(sum[3]), .c_out(carry_raw[3]));
full_adder fa4(.p(a[4]), .q(b[4]), .r(c[4]), .sum_in(sum[4]), .c_out(carry_raw[4]));
full_adder fa5(.p(a[5]), .q(b[5]), .r(c[5]), .sum_in(sum[5]), .c_out(carry_raw[5]));
full_adder fa6(.p(a[6]), .q(b[6]), .r(c[6]), .sum_in(sum[6]), .c_out(carry_raw[6]));
full_adder fa7(.p(a[7]), .q(b[7]), .r(c[7]), .sum_in(sum[7]), .c_out(carry_raw[7]));
assign carry = {carry_raw[6:0], 1'b0};
endmodule

module csa16_stage1(input [15:0] a, input [15:0] b, input [15:0] c, output [15:0] sum, output [15:0] carry);
wire [15:0] carry_raw;
full_adder fa0(.p(a[0]), .q(b[0]), .r(c[0]), .sum_in(sum[0]), .c_out(carry_raw[0]));
full_adder fa1(.p(a[1]), .q(b[1]), .r(c[1]), .sum_in(sum[1]), .c_out(carry_raw[1]));
full_adder fa2(.p(a[2]), .q(b[2]), .r(c[2]), .sum_in(sum[2]), .c_out(carry_raw[2]));
full_adder fa3(.p(a[3]), .q(b[3]), .r(c[3]), .sum_in(sum[3]), .c_out(carry_raw[3]));
full_adder fa4(.p(a[4]), .q(b[4]), .r(c[4]), .sum_in(sum[4]), .c_out(carry_raw[4]));
full_adder fa5(.p(a[5]), .q(b[5]), .r(c[5]), .sum_in(sum[5]), .c_out(carry_raw[5]));
full_adder fa6(.p(a[6]), .q(b[6]), .r(c[6]), .sum_in(sum[6]), .c_out(carry_raw[6]));
full_adder fa7(.p(a[7]), .q(b[7]), .r(c[7]), .sum_in(sum[7]), .c_out(carry_raw[7]));
full_adder fa8(.p(a[8]), .q(b[8]), .r(c[8]), .sum_in(sum[8]), .c_out(carry_raw[8]));
full_adder fa9(.p(a[9]), .q(b[9]), .r(c[9]), .sum_in(sum[9]), .c_out(carry_raw[9]));
full_adder fa10(.p(a[10]), .q(b[10]), .r(c[10]), .sum_in(sum[10]), .c_out(carry_raw[10]));
full_adder fa11(.p(a[11]), .q(b[11]), .r(c[11]), .sum_in(sum[11]), .c_out(carry_raw[11]));
full_adder fa12(.p(a[12]), .q(b[12]), .r(c[12]), .sum_in(sum[12]), .c_out(carry_raw[12]));
full_adder fa13(.p(a[13]), .q(b[13]), .r(c[13]), .sum_in(sum[13]), .c_out(carry_raw[13]));
full_adder fa14(.p(a[14]), .q(b[14]), .r(c[14]), .sum_in(sum[14]), .c_out(carry_raw[14]));
full_adder fa15(.p(a[15]), .q(b[15]), .r(c[15]), .sum_in(sum[15]), .c_out(carry_raw[15]));
assign carry = {carry_raw[14:0], 1'b0};
endmodule

module csa16_stage2(input [15:0] a, input [15:0] b, input [15:0] c, output [15:0] sum, output [15:0] carry);
wire [15:0] carry_raw;
full_adder fa0(.p(a[0]), .q(b[0]), .r(c[0]), .sum_in(sum[0]), .c_out(carry_raw[0]));
full_adder fa1(.p(a[1]), .q(b[1]), .r(c[1]), .sum_in(sum[1]), .c_out(carry_raw[1]));
full_adder fa2(.p(a[2]), .q(b[2]), .r(c[2]), .sum_in(sum[2]), .c_out(carry_raw[2]));
full_adder fa3(.p(a[3]), .q(b[3]), .r(c[3]), .sum_in(sum[3]), .c_out(carry_raw[3]));
full_adder fa4(.p(a[4]), .q(b[4]), .r(c[4]), .sum_in(sum[4]), .c_out(carry_raw[4]));
full_adder fa5(.p(a[5]), .q(b[5]), .r(c[5]), .sum_in(sum[5]), .c_out(carry_raw[5]));
full_adder fa6(.p(a[6]), .q(b[6]), .r(c[6]), .sum_in(sum[6]), .c_out(carry_raw[6]));
full_adder fa7(.p(a[7]), .q(b[7]), .r(c[7]), .sum_in(sum[7]), .c_out(carry_raw[7]));
full_adder fa8(.p(a[8]), .q(b[8]), .r(c[8]), .sum_in(sum[8]), .c_out(carry_raw[8]));
full_adder fa9(.p(a[9]), .q(b[9]), .r(c[9]), .sum_in(sum[9]), .c_out(carry_raw[9]));
full_adder fa10(.p(a[10]), .q(b[10]), .r(c[10]), .sum_in(sum[10]), .c_out(carry_raw[10]));
full_adder fa11(.p(a[11]), .q(b[11]), .r(c[11]), .sum_in(sum[11]), .c_out(carry_raw[11]));
full_adder fa12(.p(a[12]), .q(b[12]), .r(c[12]), .sum_in(sum[12]), .c_out(carry_raw[12]));
full_adder fa13(.p(a[13]), .q(b[13]), .r(c[13]), .sum_in(sum[13]), .c_out(carry_raw[13]));
full_adder fa14(.p(a[14]), .q(b[14]), .r(c[14]), .sum_in(sum[14]), .c_out(carry_raw[14]));
full_adder fa15(.p(a[15]), .q(b[15]), .r(c[15]), .sum_in(sum[15]), .c_out(carry_raw[15]));
assign carry = {carry_raw[14:0], 1'b0};
endmodule

module csa32_stage1(input [31:0] a, input [31:0] b, input [31:0] c, output [31:0] sum, output [31:0] carry);
wire [31:0] carry_raw;
full_adder fa0(.p(a[0]), .q(b[0]), .r(c[0]), .sum_in(sum[0]), .c_out(carry_raw[0]));
full_adder fa1(.p(a[1]), .q(b[1]), .r(c[1]), .sum_in(sum[1]), .c_out(carry_raw[1]));
full_adder fa2(.p(a[2]), .q(b[2]), .r(c[2]), .sum_in(sum[2]), .c_out(carry_raw[2]));
full_adder fa3(.p(a[3]), .q(b[3]), .r(c[3]), .sum_in(sum[3]), .c_out(carry_raw[3]));
full_adder fa4(.p(a[4]), .q(b[4]), .r(c[4]), .sum_in(sum[4]), .c_out(carry_raw[4]));
full_adder fa5(.p(a[5]), .q(b[5]), .r(c[5]), .sum_in(sum[5]), .c_out(carry_raw[5]));
full_adder fa6(.p(a[6]), .q(b[6]), .r(c[6]), .sum_in(sum[6]), .c_out(carry_raw[6]));
full_adder fa7(.p(a[7]), .q(b[7]), .r(c[7]), .sum_in(sum[7]), .c_out(carry_raw[7]));
full_adder fa8(.p(a[8]), .q(b[8]), .r(c[8]), .sum_in(sum[8]), .c_out(carry_raw[8]));
full_adder fa9(.p(a[9]), .q(b[9]), .r(c[9]), .sum_in(sum[9]), .c_out(carry_raw[9]));
full_adder fa10(.p(a[10]), .q(b[10]), .r(c[10]), .sum_in(sum[10]), .c_out(carry_raw[10]));
full_adder fa11(.p(a[11]), .q(b[11]), .r(c[11]), .sum_in(sum[11]), .c_out(carry_raw[11]));
full_adder fa12(.p(a[12]), .q(b[12]), .r(c[12]), .sum_in(sum[12]), .c_out(carry_raw[12]));
full_adder fa13(.p(a[13]), .q(b[13]), .r(c[13]), .sum_in(sum[13]), .c_out(carry_raw[13]));
full_adder fa14(.p(a[14]), .q(b[14]), .r(c[14]), .sum_in(sum[14]), .c_out(carry_raw[14]));
full_adder fa15(.p(a[15]), .q(b[15]), .r(c[15]), .sum_in(sum[15]), .c_out(carry_raw[15]));
full_adder fa16(.p(a[16]), .q(b[16]), .r(c[16]), .sum_in(sum[16]), .c_out(carry_raw[16]));
full_adder fa17(.p(a[17]), .q(b[17]), .r(c[17]), .sum_in(sum[17]), .c_out(carry_raw[17]));
full_adder fa18(.p(a[18]), .q(b[18]), .r(c[18]), .sum_in(sum[18]), .c_out(carry_raw[18]));
full_adder fa19(.p(a[19]), .q(b[19]), .r(c[19]), .sum_in(sum[19]), .c_out(carry_raw[19]));
full_adder fa20(.p(a[20]), .q(b[20]), .r(c[20]), .sum_in(sum[20]), .c_out(carry_raw[20]));
full_adder fa21(.p(a[21]), .q(b[21]), .r(c[21]), .sum_in(sum[21]), .c_out(carry_raw[21]));
full_adder fa22(.p(a[22]), .q(b[22]), .r(c[22]), .sum_in(sum[22]), .c_out(carry_raw[22]));
full_adder fa23(.p(a[23]), .q(b[23]), .r(c[23]), .sum_in(sum[23]), .c_out(carry_raw[23]));
full_adder fa24(.p(a[24]), .q(b[24]), .r(c[24]), .sum_in(sum[24]), .c_out(carry_raw[24]));
full_adder fa25(.p(a[25]), .q(b[25]), .r(c[25]), .sum_in(sum[25]), .c_out(carry_raw[25]));
full_adder fa26(.p(a[26]), .q(b[26]), .r(c[26]), .sum_in(sum[26]), .c_out(carry_raw[26]));
full_adder fa27(.p(a[27]), .q(b[27]), .r(c[27]), .sum_in(sum[27]), .c_out(carry_raw[27]));
full_adder fa28(.p(a[28]), .q(b[28]), .r(c[28]), .sum_in(sum[28]), .c_out(carry_raw[28]));
full_adder fa29(.p(a[29]), .q(b[29]), .r(c[29]), .sum_in(sum[29]), .c_out(carry_raw[29]));
full_adder fa30(.p(a[30]), .q(b[30]), .r(c[30]), .sum_in(sum[30]), .c_out(carry_raw[30]));
full_adder fa31(.p(a[31]), .q(b[31]), .r(c[31]), .sum_in(sum[31]), .c_out(carry_raw[31]));
assign carry = {carry_raw[30:0], 1'b0};
endmodule

module csa32_stage2(input [31:0] a, input [31:0] b, input [31:0] c, output [31:0] sum, output [31:0] carry);
wire [31:0] carry_raw;
full_adder fa0(.p(a[0]), .q(b[0]), .r(c[0]), .sum_in(sum[0]), .c_out(carry_raw[0]));
full_adder fa1(.p(a[1]), .q(b[1]), .r(c[1]), .sum_in(sum[1]), .c_out(carry_raw[1]));
full_adder fa2(.p(a[2]), .q(b[2]), .r(c[2]), .sum_in(sum[2]), .c_out(carry_raw[2]));
full_adder fa3(.p(a[3]), .q(b[3]), .r(c[3]), .sum_in(sum[3]), .c_out(carry_raw[3]));
full_adder fa4(.p(a[4]), .q(b[4]), .r(c[4]), .sum_in(sum[4]), .c_out(carry_raw[4]));
full_adder fa5(.p(a[5]), .q(b[5]), .r(c[5]), .sum_in(sum[5]), .c_out(carry_raw[5]));
full_adder fa6(.p(a[6]), .q(b[6]), .r(c[6]), .sum_in(sum[6]), .c_out(carry_raw[6]));
full_adder fa7(.p(a[7]), .q(b[7]), .r(c[7]), .sum_in(sum[7]), .c_out(carry_raw[7]));
full_adder fa8(.p(a[8]), .q(b[8]), .r(c[8]), .sum_in(sum[8]), .c_out(carry_raw[8]));
full_adder fa9(.p(a[9]), .q(b[9]), .r(c[9]), .sum_in(sum[9]), .c_out(carry_raw[9]));
full_adder fa10(.p(a[10]), .q(b[10]), .r(c[10]), .sum_in(sum[10]), .c_out(carry_raw[10]));
full_adder fa11(.p(a[11]), .q(b[11]), .r(c[11]), .sum_in(sum[11]), .c_out(carry_raw[11]));
full_adder fa12(.p(a[12]), .q(b[12]), .r(c[12]), .sum_in(sum[12]), .c_out(carry_raw[12]));
full_adder fa13(.p(a[13]), .q(b[13]), .r(c[13]), .sum_in(sum[13]), .c_out(carry_raw[13]));
full_adder fa14(.p(a[14]), .q(b[14]), .r(c[14]), .sum_in(sum[14]), .c_out(carry_raw[14]));
full_adder fa15(.p(a[15]), .q(b[15]), .r(c[15]), .sum_in(sum[15]), .c_out(carry_raw[15]));
full_adder fa16(.p(a[16]), .q(b[16]), .r(c[16]), .sum_in(sum[16]), .c_out(carry_raw[16]));
full_adder fa17(.p(a[17]), .q(b[17]), .r(c[17]), .sum_in(sum[17]), .c_out(carry_raw[17]));
full_adder fa18(.p(a[18]), .q(b[18]), .r(c[18]), .sum_in(sum[18]), .c_out(carry_raw[18]));
full_adder fa19(.p(a[19]), .q(b[19]), .r(c[19]), .sum_in(sum[19]), .c_out(carry_raw[19]));
full_adder fa20(.p(a[20]), .q(b[20]), .r(c[20]), .sum_in(sum[20]), .c_out(carry_raw[20]));
full_adder fa21(.p(a[21]), .q(b[21]), .r(c[21]), .sum_in(sum[21]), .c_out(carry_raw[21]));
full_adder fa22(.p(a[22]), .q(b[22]), .r(c[22]), .sum_in(sum[22]), .c_out(carry_raw[22]));
full_adder fa23(.p(a[23]), .q(b[23]), .r(c[23]), .sum_in(sum[23]), .c_out(carry_raw[23]));
full_adder fa24(.p(a[24]), .q(b[24]), .r(c[24]), .sum_in(sum[24]), .c_out(carry_raw[24]));
full_adder fa25(.p(a[25]), .q(b[25]), .r(c[25]), .sum_in(sum[25]), .c_out(carry_raw[25]));
full_adder fa26(.p(a[26]), .q(b[26]), .r(c[26]), .sum_in(sum[26]), .c_out(carry_raw[26]));
full_adder fa27(.p(a[27]), .q(b[27]), .r(c[27]), .sum_in(sum[27]), .c_out(carry_raw[27]));
full_adder fa28(.p(a[28]), .q(b[28]), .r(c[28]), .sum_in(sum[28]), .c_out(carry_raw[28]));
full_adder fa29(.p(a[29]), .q(b[29]), .r(c[29]), .sum_in(sum[29]), .c_out(carry_raw[29]));
full_adder fa30(.p(a[30]), .q(b[30]), .r(c[30]), .sum_in(sum[30]), .c_out(carry_raw[30]));
full_adder fa31(.p(a[31]), .q(b[31]), .r(c[31]), .sum_in(sum[31]), .c_out(carry_raw[31]));
assign carry = {carry_raw[30:0], 1'b0};
endmodule

module vedic(input [1:0] a, input [1:0] b, output [3:0] multiply);
wire p0, x1, x2, x3, p1, p2, c1, c2;
assign p0 = a[0] & b[0];
assign x1 = a[0] & b[1];
assign x2 = a[1] & b[0];
assign x3 = a[1] & b[1];
half_adder h1(.x(x1), .y(x2), .su(p1), .carry(c1));
half_adder h2(.x(c1), .y(x3), .su(p2), .carry(c2));
assign multiply = {c2, p2, p1, p0};
endmodule

module vedic4(input [3:0] a, input [3:0] b, output [7:0] multiply);
wire [3:0] q0, q1, q2, q3;
vedic m0(.a(a[1:0]), .b(b[1:0]), .multiply(q0));
vedic m1(.a(a[3:2]), .b(b[1:0]), .multiply(q1));
vedic m2(.a(a[1:0]), .b(b[3:2]), .multiply(q2));
vedic m3(.a(a[3:2]), .b(b[3:2]), .multiply(q3));
wire [7:0] pp0, pp1, pp2, pp3;
assign pp0 = {4'b0000, q0};
assign pp1 = {2'b00, q1, 2'b00};
assign pp2 = {2'b00, q2, 2'b00};
assign pp3 = {q3, 4'b0000};
wire [7:0] s1, c1, s2, c2;
csa8_stage1 cs1(.a(pp0), .b(pp1), .c(pp2), .sum(s1), .carry(c1));
csa8_stage2 cs2(.a(s1), .b(c1), .c(pp3), .sum(s2), .carry(c2));
assign multiply = s2 + c2;
endmodule

module vedic8(input [7:0] a, input [7:0] b, output [15:0] multiply);
wire [7:0] q0, q1, q2, q3;
vedic4 m0(.a(a[3:0]), .b(b[3:0]), .multiply(q0));
vedic4 m1(.a(a[7:4]), .b(b[3:0]), .multiply(q1));
vedic4 m2(.a(a[3:0]), .b(b[7:4]), .multiply(q2));
vedic4 m3(.a(a[7:4]), .b(b[7:4]), .multiply(q3));
wire [7:0] r0, r1, r2, r3;
assign r0 = q0; assign r1 = q1; assign r2 = q2; assign r3 = q3;
wire [15:0] pp0, pp1, pp2, pp3;
assign pp0 = {8'b0, r0};
assign pp1 = {4'b0, r1, 4'b0};
assign pp2 = {4'b0, r2, 4'b0};
assign pp3 = {r3, 8'b0};
wire [15:0] s1, c1, s2, c2;
csa16_stage1 cs1(.a(pp0), .b(pp1), .c(pp2), .sum(s1), .carry(c1));
csa16_stage2 cs2(.a(s1), .b(c1), .c(pp3), .sum(s2), .carry(c2));
assign multiply = s2 + c2;
endmodule

module vedic16(input [15:0] a, input [15:0] b, output [31:0] multiply);
wire [15:0] q0, q1, q2, q3;
vedic8 m0(.a(a[7:0]), .b(b[7:0]), .multiply(q0));
vedic8 m1(.a(a[15:8]), .b(b[7:0]), .multiply(q1));
vedic8 m2(.a(a[7:0]), .b(b[15:8]), .multiply(q2));
vedic8 m3(.a(a[15:8]), .b(b[15:8]), .multiply(q3));
wire [31:0] pp0, pp1, pp2, pp3;
assign pp0 = {16'b0, q0};
assign pp1 = {8'b0, q1, 8'b0};
assign pp2 = {8'b0, q2, 8'b0};
assign pp3 = {q3, 16'b0};
wire [31:0] s1, c1, s2, c2;
csa32_stage1 cs1(.a(pp0), .b(pp1), .c(pp2), .sum(s1), .carry(c1));
csa32_stage2 cs2(.a(s1), .b(c1), .c(pp3), .sum(s2), .carry(c2));
assign multiply = s2 + c2;
endmodule



module mac_2(
    input         clk,
    input         reset,
    input         enable,
    input  [15:0] A,
    input  [15:0] B,
    output [31:0] MAC_out
);

wire [31:0] product;

vedic16 M1 (
    .a(A),
    .b(B),
    .multiply(product)
);

reg [31:0] acc;

always @(posedge clk) begin
    if (reset)
        acc <= 32'b0;
    else if (enable)
        acc <= acc + product;
end

assign MAC_out = acc;

endmodule
