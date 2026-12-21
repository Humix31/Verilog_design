module tb;

reg [3:0] D;
reg CLK, EN;
wire [3:0] Q;

register_4bit uut (
    .D(D),
    .CLK(CLK),
    .EN(EN),
    .Q(Q)
);

always #5 CLK = ~CLK;

initial begin
    CLK = 0;
    EN = 0;
    D = 4'b0000;

    #10 EN = 1;
        D = 4'b1011;

    #10 D = 4'b1100;

    #10 EN = 0;
        D = 4'b0101;

    #20 EN = 1;

    #10 D = 4'b1111;

    #20 $finish;
end

initial begin
    $monitor("Time=%0t | CLK=%b | EN=%b | D=%b | Q=%b",
             $time, CLK, EN, D, Q);
end

endmodule