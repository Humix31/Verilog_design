module tb;

reg D, CLK, RESET;
wire Q;

d_flipflop1 uut (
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

    #10 $finish;
end

initial begin
    $monitor("Time=%0t | D=%b | CLK=%b | RESET=%b | Q=%b",
              $time, D, CLK, RESET, Q);
end

endmodule