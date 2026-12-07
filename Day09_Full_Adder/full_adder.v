module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);

wire sum1;
wire carry1;
wire carry2;

assign sum1 = a ^ b;
assign sum = sum1 ^ cin;
assign carry1 = a & b;
assign carry2 = sum1 & cin;
assign cout = carry1 | carry2;
endmodule