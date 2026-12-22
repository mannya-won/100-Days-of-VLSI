module decoder_3to8(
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
assign y0 = ~a2 & ~a1 & ~a0;
assign y1 = ~a2 & ~a1 & a0;
assign y2 = ~a2 & a1 & ~a0;
assign y3 = ~a2 & a1 & a0;
assign y4 = a2 & ~a1 & ~a0;
assign y5 = a2 & ~a1 & a0;
assign y6 = a2 & a1 & ~a0;
assign y7 = a2 & a1 & a0;

endmodule