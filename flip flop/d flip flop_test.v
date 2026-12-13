module tb_d_flipflop;

reg D, CLK;
wire Q;

d_flipflop DUT(D, CLK, Q);

initial begin
    CLK = 0;
    D = 0;

    #10 D = 1;
    #10 D = 0;
    #10 D = 1;
    #10 D = 1;
    #10 D = 0;

    #10 $finish;
end

always #5 CLK = ~CLK;

initial begin
    $monitor("Time=%0t CLK=%b D=%b Q=%b", $time, CLK, D, Q);
end

endmodule