module tb;

reg D, CLK, EN;
wire Q;

dff_enable uut (
    .D(D),
    .CLK(CLK),
    .EN(EN),
    .Q(Q)
);

always #5 CLK = ~CLK;

initial begin

    CLK = 0;
    D = 0;
    EN = 0;

    #10 EN = 1;
    #5 D = 1;

    #10 D = 0;

    #10 EN = 0;
    D = 1;

    #20 EN = 1;

    #10 D = 1;

    #20 $finish;

end

initial begin
    $monitor("Time=%0t | CLK=%b | EN=%b | D=%b | Q=%b",
             $time, CLK, EN, D, Q);
end

endmodule