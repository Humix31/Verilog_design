module tb;

reg T, CLK;
wire Q;

t_flipflop uut (
    .T(T),
    .CLK(CLK),
    .Q(Q)
);

always #5 CLK = ~CLK;

initial begin
    CLK = 0;
    T = 0;

    #10 T = 1;

    #30 T = 0;

    #20 T = 1;

    #30 $finish;
end

initial begin
    $monitor("Time=%0t | CLK=%b | T=%b | Q=%b",
             $time, CLK, T, Q);
end

endmodule