module tb;
reg J, K, CLK;
wire Q;
jk_flipflop_ uut (
    .J(J),
    .K(K),
    .CLK(CLK),
    .Q(Q)
);
always #5 CLK = ~CLK;
initial begin
    CLK = 0;
    J = 0;
    K = 1;

    #10 J = 1;
        K = 0;

    #10 J = 0;
        K = 0;

    #10 J = 1;
        K = 1;

    #20 J = 0;
        K = 1;

    #10 $finish;

end
initial begin
    $monitor("Time=%0t | CLK=%b | J=%b | K=%b | Q=%b",
             $time, CLK, J, K, Q);
end
endmodule