module decoder_4to16_test;

reg [3:0] A;
wire [15:0] Y1, Y2;
integer i;

decoder_4to16_case c1(
    .A(A),
    .Y(Y1)
);

decoder_4to16_dataflow c2(
    .A(A),
    .Y(Y2)
);

initial begin
    $dumpfile("decoder_4to16.vcd");
    $dumpvars(0, decoder_4to16_test);

    $monitor("A=%b | Case Y=%b | Dataflow Y=%b", A, Y1, Y2);

    for (i = 0; i < 16; i = i + 1) begin
        A = i;
        #10;
    end

    $finish;
end

endmodule