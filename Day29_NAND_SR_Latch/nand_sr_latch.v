module nand_sr_latch(
    input Sbar,
    input Rbar,
    output Q,
    output Qbar
);

nand(Q, Sbar, Qbar);
nand(Qbar, Rbar, Q);

endmodule