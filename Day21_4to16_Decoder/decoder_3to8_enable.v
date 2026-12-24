module decoder_3to8_enable(
    input en,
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
    output y7
);
assign y0 = en & ~a2 & ~a1 & ~a0;
assign y1 = en & ~a2 & ~a1 & a0;
assign y2 = en & ~a2 & a1 & ~a0;
assign y3 = en & ~a2 & a1 & a0;
assign y4 = en & a2 & ~a1 & ~a0;
assign y5 = en & a2 & ~a1 & a0;
assign y6 = en & a2 & a1 & ~a0;
assign y7 = en & a2 & a1 & a0;

endmodule
