module priority_encoder_4to2(
    input i3,
    input i2,
    input i1,
    input i0,
    output y1,
    output y0,
    output valid
);

assign y1 = i3 | i2;
assign y0 = i3 | (~i2 & i1);
assign valid = i3 | i2 | i1 | i0;

endmodule