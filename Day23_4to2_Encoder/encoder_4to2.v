module encoder_4to2(
    input i3,
    input i2,
    input i1,
    input i0,
    output y1,
    output y0,
    output valid
);

wire valid_i0;
wire valid_i1;
wire valid_i2;
wire valid_i3;

assign y1 = i2 | i3;
assign y0 = i1 | i3;

assign valid_i0 = i0 & ~i1 & ~i2 & ~i3;
assign valid_i1 = ~i0 & i1 & ~i2 & ~i3;
assign valid_i2 = ~i0 & ~i1 & i2 & ~i3;
assign valid_i3 = ~i0 & ~i1 & ~i2 & i3;
assign valid = valid_i0 | valid_i1 | valid_i2 | valid_i3;

endmodule