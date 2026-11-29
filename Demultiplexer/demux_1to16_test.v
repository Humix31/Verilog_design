module demux_1to16_test;

reg D;
reg [3:0] S;
wire [15:0] Y;

integer i;

demux_1to16 uut(
    .D(D),
    .S(S),
    .Y(Y)
);

initial begin
    $dumpfile("demux_1to16.vcd");
    $dumpvars(0, demux_1to16_test);

    D = 1;

    for(i = 0; i < 16; i = i + 1) begin
        S = i;
        #10;
    end

    D = 0;
    S = 0;
    #10;

    $finish;
end

initial begin
    $monitor("D=%b | S=%b | Y=%h", D, S, Y);
end

endmodule