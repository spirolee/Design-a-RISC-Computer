{\rtf1\ansi\ansicpg1252\cocoartf2636
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx566\tx1133\tx1700\tx2267\tx2834\tx3401\tx3968\tx4535\tx5102\tx5669\tx6236\tx6803\pardirnatural\partightenfactor0

\f0\fs24 \cf0 module pc_reg (\
output reg [31:0] Q, input [31:0] D, input wr, inc, clr, clk\
);\
initial Q = 0; always @(posedge clk) begin\
if(clr)\
Q = 0;\
else if(wr)\
Q = D;\
else if(inc)\
Q = Q + 1;\
end\
endmodule}