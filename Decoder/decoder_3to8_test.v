module decoder_3to8_test;

reg [2:0] A;
wire [7:0] Y1, Y2;
integer i;

decoder_3to8_case c1(
    .A(A),
    .Y(Y1)
);

decoder_3to8_dataflow c2(
    .A(A),
    .Y(Y2)
);

initial begin
    $dumpfile("decoder_3to8.vcd");
    $dumpvars(0, decoder_3to8_test);

    $monitor("A=%b | Case Y=%b | Dataflow Y=%b", A, Y1, Y2);

    for (i = 0; i < 8; i = i + 1) begin
        A = i;
        #10;
    end

    $finish;
end

endmodule