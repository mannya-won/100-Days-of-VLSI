module full_subtractor(
    input a,
    input b,
    input bin,
    output difference,
    output bout
);

wire diff1;
wire borrow1;
wire borrow2;

assign diff1 = a ^ b;
assign difference = diff1 ^ bin;
assign borrow1 = (~a) & b;
assign borrow2 = (~diff1) & bin;
assign bout = borrow1 | borrow2;

endmodule