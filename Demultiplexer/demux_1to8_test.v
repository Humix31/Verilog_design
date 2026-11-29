module demux_1to8_test;

reg D;
reg [2:0] S;
wire [7:0] Y;

integer i;

demux_1to8 uut(
    .D(D),
    .S(S),
    .Y(Y)
);

initial begin
    $dumpfile("demux_1to8.vcd");
    $dumpvars(0, demux_1to8_test);

    D = 1;

    for(i = 0; i < 8; i = i + 1) begin
        S = i;
        #10;
    end

    D = 0;
    S = 0;
    #10;

    $finish;
end

initial begin
    $monitor("D=%b | S=%b | Y=%b", D, S, Y);
end

endmodule