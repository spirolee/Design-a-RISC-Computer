{\rtf1\ansi\ansicpg1252\cocoartf2636
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx566\tx1133\tx1700\tx2267\tx2834\tx3401\tx3968\tx4535\tx5102\tx5669\tx6236\tx6803\pardirnatural\partightenfactor0

\f0\fs24 \cf0 module alu(\
input [3:0] select, input signed [31:0] A, input signed [31:0] B, output [63:0] Z, output carry\
);\
wire [63:0] mult_res; wire [31:0] ror_res, rol_res; reg [31:0] RLo, RHi; assign Z = \{RHi, RLo\};\
mult mult(mult_res, A, B); rotate_right ror(ror_res, A, B); rotate_left rol(rol_res, A, B);\
always @(*) begin\
case(select)\
4'b0001: // ADD\
RLo = A + B;\
4'b0010: // SUB\
RLo = A - B ;\
4'b0011: begin // MULT\
RLo = mult_res[31:0]; RHi = mult_res[63:32];\
end 4'b0101: begin// DIV\
RHi <= A % B; RLo <= (A - RHi) / B;\
end 4'b0110: // AND\
RLo = A & B;\
4'b0111: // OR\
RLo = A | B;\
4'b1000: // NEG\
RLo = ~B + 1;\
4'b1010: // NOT\
RLo = ~B;\
4'b1011: // SHRA\
RLo = A >>> B;\
4'b1100: // SHL\
RLo = A << B;\
4'b1101: // SHR\
RLo = A >> B;\
4'b1110: // ROL\
RLo = rol_res;\
4'b1111: // ROR\
RLo = ror_res;\
default:\
RLo = B;\
endcase\
end\
endmodule}