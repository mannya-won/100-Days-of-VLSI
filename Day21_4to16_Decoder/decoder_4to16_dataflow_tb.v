module decoder_4to16_dataflow_tb;
reg a3;
reg a2;
reg a1;
reg a0;

wire y0;
wire y1;
wire y2;
wire y3;
wire y4;
wire y5;
wire y6;
wire y7;
wire y8;
wire y9;
wire y10;
wire y11;
wire y12;
wire y13;
wire y14;
wire y15;

decoder_4to16_dataflow uut(
    .a3(a3),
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
    .y7(y7),
    .y8(y8),
    .y9(y9),
    .y10(y10),
    .y11(y11),
    .y12(y12),
    .y13(y13),
    .y14(y14),
    .y15(y15)
);

initial begin
    $dumpfile("decoder_4to16_dataflow.vcd");
    $dumpvars(0, decoder_4to16_dataflow_tb);

    a3=0; a2=0; a1=0; a0=0;
    #10;
    a3=0; a2=0; a1=0; a0=1;
    #10;
    a3=0; a2=0; a1=1; a0=0;
    #10;
    a3=0; a2=0; a1=1; a0=1;
    #10;
    a3=0; a2=1; a1=0; a0=0;
    #10;
    a3=0; a2=1; a1=0; a0=1;
    #10;
    a3=0; a2=1; a1=1; a0=0;
    #10;
    a3=0; a2=1; a1=1; a0=1;
    #10;
    a3=1; a2=0; a1=0; a0=0;
    #10;
    a3=1; a2=0; a1=0; a0=1;
    #10;
    a3=1; a2=0; a1=1; a0=0;
    #10;
    a3=1; a2=0; a1=1; a0=1;
    #10;
    a3=1; a2=1; a1=0; a0=0;
    #10;
    a3=1; a2=1; a1=0; a0=1;
    #10;
    a3=1; a2=1; a1=1; a0=0;
    #10;
    a3=1; a2=1; a1=1; a0=1;
    #10;

    $finish;
end

endmodule