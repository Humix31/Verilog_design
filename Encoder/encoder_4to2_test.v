module encoder_4to2_test;

reg [3:0] D;

wire [1:0] Y1, Y2;
wire V1, V2;

encoder_4to2_case c1(
    .D(D),
    .Y(Y1),
    .V(V1)
);

encoder_4to2_dataflow c2(
    .D(D),
    .Y(Y2),
    .V(V2)
);

initial begin

    $dumpfile("encoder_4to2.vcd");
    $dumpvars(0, encoder_4to2_test);

    D = 4'b0000; #10;
    D = 4'b0001; #10;
    D = 4'b0010; #10;
    D = 4'b0100; #10;
    D = 4'b1000; #10;

    $finish;

end

initial begin
    $monitor("D=%b | CASE: Y=%b V=%b | DATAFLOW: Y=%b V=%b",
             D, Y1, V1, Y2, V2);
end

endmodule