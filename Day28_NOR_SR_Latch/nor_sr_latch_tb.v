module nor_sr_latch_tb;
reg S, R;
wire Q, Qbar;

nor_sr_latch uut(
    .S(S),
    .R(R),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

    $dumpfile("nor_sr_latch.vcd");
    $dumpvars(0, nor_sr_latch_tb);

    S=1; R=0;
    #10;
    S=0; R=0;
    #10;
    S=0; R=1;
    #10;
    S=0; R=0;
    #10;
    S=1; R=0;
    #10;
    S=0; R=0;
    #10;
    S=1; R=1;
    #10;

    $finish;

end

endmodule