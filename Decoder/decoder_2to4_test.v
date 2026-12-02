module decoder_2to4_test;

reg [1:0] A;
wire [3:0] Y1, Y2;
integer i;

decoder_2to4_case c1(
    .A(A),
    .Y(Y1)
);

decoder_2to4_dataflow c2(
    .A(A),
    .Y(Y2)
);

initial begin
    $dumpfile("decoder_2to4.vcd");
    $dumpvars(0, decoder_2to4_test);

    $monitor("A=%b | Case Y=%b | Dataflow Y=%b", A, Y1, Y2);

    for (i = 0; i < 4; i = i + 1) begin
        A = i;
        #10;
    end

    $finish;
end

endmodule