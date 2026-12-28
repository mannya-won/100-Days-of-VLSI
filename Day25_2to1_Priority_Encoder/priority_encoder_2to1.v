module priority_encoder_2to1(
    input i1,
    input i0,
    output y0,
    output valid
);

assign y0 = i1;
assign valid = i0 | i1;

endmodule