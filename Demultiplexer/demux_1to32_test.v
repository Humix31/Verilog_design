module demux_1to32_test;

reg D;
reg [4:0] S;
wire [31:0] Y;

integer i;

demux_1to32 uut(
    .D(D),
    .S(S),
    .Y(Y)
);

initial begin
    $dumpfile("demux_1to32.vcd");
    $dumpvars(0, demux_1to32_test);

    D = 1;

    for(i = 0; i < 32; i = i + 1) begin
        S = i;
        #10;
    end

    D = 0;
    S = 0;
    #10;

    $finish;
end

initial begin
    $monitor("D=%b | S=%d | Y=%h", D, S, Y);
end

endmodule