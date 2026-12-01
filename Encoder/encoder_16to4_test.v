module encoder_16to4_test;

reg [15:0] D;

wire [3:0] Y1, Y2;
wire V1, V2;

integer i;

encoder_16to4_case c1(
    .D(D),
    .Y(Y1),
    .V(V1)
);

encoder_16to4_dataflow c2(
    .D(D),
    .Y(Y2),
    .V(V2)
);

initial begin

    $dumpfile("encoder_16to4.vcd");
    $dumpvars(0, encoder_16to4_test);

    $monitor("Time=%0t | D=%h | Case Y=%b V=%b | Dataflow Y=%b V=%b",
             $time, D, Y1, V1, Y2, V2);

    D = 16'b0;
    #10;

    for(i = 0; i < 16; i = i + 1) begin
        D = 16'b1 << i;
        #10;
    end

    $finish;

end

endmodule