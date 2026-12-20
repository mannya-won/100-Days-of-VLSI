module decoder_1to2_tb;

reg a;

wire y0;
wire y1;

decoder_1to2 uut(
    .a(a),
    .y0(y0),
    .y1(y1)
);

initial begin

    $dumpfile("decoder_1to2.vcd");
    $dumpvars(0, decoder_1to2_tb);

    a=0;
    #10;

    a=1;
    #10;

    $finish;
end

endmodule