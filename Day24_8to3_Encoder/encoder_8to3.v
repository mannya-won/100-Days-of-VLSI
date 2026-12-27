module encoder_8to3(
    input i7,
    input i6,
    input i5,
    input i4,
    input i3,
    input i2,
    input i1,
    input i0,
    output y2,
    output y1,
    output y0,
    output valid
);

wire any_high;
wire multiple_group1;
wire multiple_group2;
wire both_groups_high;
wire multiple_high;

assign y2 = i4 | i5 | i6 | i7;
assign y1 = i2 | i3 | i6 | i7;
assign y0 = i1 | i3 | i5 | i7;

assign any_high = i0 | i1 | i2 | i3 | i4 | i5 | i6 | i7;
assign both_groups_high = (i0 | i1 | i2 | i3) & (i4 | i5 | i6 | i7);
assign multiple_group1 =(i0 & i1) | (i0 & i2) | (i0 & i3) | (i1 & i2) | (i1 & i3) | (i2 & i3);
assign multiple_group2 =(i4 & i5) | (i4 & i6) | (i4 & i7) | (i5 & i6) | (i5 & i7) | (i6 & i7);
assign multiple_high = both_groups_high | multiple_group1 | multiple_group2;

assign valid = any_high & (~multiple_high);

endmodule