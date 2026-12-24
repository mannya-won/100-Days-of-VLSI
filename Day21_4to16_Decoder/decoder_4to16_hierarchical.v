module decoder_4to16_hierarchical(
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

wire en1;
wire en2;

assign en1 = ~a3;
assign en2 = a3;

decoder_3to8_enable decoder_low(
    .en(en1),
    .a2(a2),
    .a1(a1),
    .a0(a0),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3),
    .y4(y4),
    .y5(y5),
    .y6(y6),
    .y7(y7)
);

decoder_3to8_enable decoder_high(
    .en(en2),
    .a2(a2),
    .a1(a1),
    .a0(a0),
    .y0(y8),
    .y1(y9),
    .y2(y10),
    .y3(y11),
    .y4(y12),
    .y5(y13),
    .y6(y14),
    .y7(y15)
);

endmodule

