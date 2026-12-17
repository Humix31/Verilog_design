module tb;

reg D, CLK, RESET;
wire Q;

d_flipflop_sync_reset uut (
    .D(D),
    .CLK(CLK),
    .RESET(RESET),
    .Q(Q)
);

always #5 CLK = ~CLK;

initial begin
    CLK = 0;
    D = 0;
    RESET = 1;

    #10 RESET = 0;

    #5 D = 1;
    #10 D = 0;

    #5 RESET = 1;
    #10 RESET = 0;

    #10 D = 1;

    #20 $finish;
end

initial begin
    $monitor("Time=%0t | CLK=%b | D=%b | RESET=%b | Q=%b",
             $time, CLK, D, RESET, Q);
end

endmodule