module encoder_2to1(
    input i1,
    input i0,
    output valid,
    output y
);

assign y = i1;
assign valid = i1 ^ i0;

endmodule