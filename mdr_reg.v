{\rtf1\ansi\ansicpg1252\cocoartf2636
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx566\tx1133\tx1700\tx2267\tx2834\tx3401\tx3968\tx4535\tx5102\tx5669\tx6236\tx6803\pardirnatural\partightenfactor0

\f0\fs24 \cf0 module mdr_reg(out, MdataIn, bus, en, rd, clr, clk); output reg [31:0] out; input [31:0] MdataIn, bus; input en, rd, clr, clk; wire [31:0] in; always @(posedge clk or posedge clr)\
if(clr)\
out = 0;\
else if(rd)\
out = bus;\
else\
out = MdataIn;\
endmodule}