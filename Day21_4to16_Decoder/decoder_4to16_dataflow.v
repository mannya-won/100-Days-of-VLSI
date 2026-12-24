module decoder_4to16_dataflow(
    input a3,
    input a2,
    input a1,
    input a0,
    output y0,
    output y1,
    output y2,
    output y3,
    output y4,
    output y5,
    output y6,
    output y7,
    output y8,
    output y9,
    output y10,
    output y11,
    output y12,
    output y13,
    output y14,
    output y15
);
assign y0 = ~a3 & ~a2 & ~a1 & ~a0;
assign y1 = ~a3 & ~a2 & ~a1 & a0;
assign y2 = ~a3 & ~a2 & a1 & ~a0;
assign y3 = ~a3 & ~a2 & a1 & a0;
assign y4 = ~a3 & a2 & ~a1 & ~a0;
assign y5 = ~a3 & a2 & ~a1 & a0;
assign y6 = ~a3 & a2 & a1 & ~a0;
assign y7 = ~a3 & a2 & a1 & a0;
assign y8 = a3 & ~a2 & ~a1 & ~a0;
assign y9 = a3 & ~a2 & ~a1 & a0;
assign y10 = a3 & ~a2 & a1 & ~a0;
assign y11= a3 & ~a2 & a1 & a0;
assign y12= a3 & a2 & ~a1 & ~a0;
assign y13= a3 & a2 & ~a1 & a0;
assign y14= a3 & a2 & a1 & ~a0;
assign y15 = a3 & a2 & a1 & a0;

endmodule