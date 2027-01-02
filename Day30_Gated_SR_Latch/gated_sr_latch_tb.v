module gated_sr_latch_tb;

reg S, R, EN;
wire Q, Qbar;

gated_sr_latch uut(
    .S(S),
    .R(R),
    .EN(EN),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin

    $dumpfile("gated_sr_latch.vcd");
    $dumpvars(0, gated_sr_latch_tb);

    EN=1; S=1; R=0;
    #10;
    EN=0; S=0; R=1;
    #10;
    EN=1; S=0; R=1;
    #10;
    EN=0; S=1; R=0;
    #10;
    EN=1; S=1; R=0;
    #10;
    EN=1; S=0; R=0;
    #10;
    EN=0; S=1; R=1;
    #10;
    EN=1; S=1; R=1;
    #10;
    
    $finish;

end

endmodule