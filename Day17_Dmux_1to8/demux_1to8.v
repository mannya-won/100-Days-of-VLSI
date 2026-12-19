module demux_1to8(
    input d,
    input s2,
    input s1,
    input s0,
    output y0,
    output y1,
    output y2,
    output y3,
    output y4,
    output y5,
    output y6,
    output y7
);

assign y0 = d & ~s2 & ~s1 & ~s0;
assign y1 = d & ~s2 & ~s1 & s0;
assign y2 = d & ~s2 & s1 & ~s0;
assign y3 = d & ~s2 & s1 & s0;
assign y4 = d & s2 & ~s1 & ~s0;
assign y5 = d & s2 & ~s1 & s0;
assign y6 = d & s2 & s1 & ~s0;
assign y7 = d & s2 & s1 & s0;

endmodule
