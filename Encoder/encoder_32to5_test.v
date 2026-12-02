module encoder_32to5_test;

reg [31:0] D;
wire [4:0] Y1, Y2;
wire V1, V2;
integer i;

encoder_32to5_case c1(
    .D(D), .Y(Y1), .V(V1)
);

encoder_32to5_dataflow c2(
    .D(D), .Y(Y2), .V(V2)
);

initial begin
    $dumpfile("encoder_32to5.vcd");
    $dumpvars(0, encoder_32to5_test);

    $monitor("D=%h | Case Y=%d V=%b | Dataflow Y=%d V=%b",
             D, Y1, V1, Y2, V2);

    D = 32'b0;
    #10;

    for (i = 0; i < 32; i = i + 1) begin
        D = 32'b1 << i;
        #10;
    end

    $finish;
end

endmodule