
module tb;

    reg [3:0] D;
    reg CLK, EN, RESET;
    wire [3:0] Q;

    pipo_register uut (
        .D(D),
        .CLK(CLK),
        .EN(EN),
        .RESET(RESET),
        .Q(Q)
    );

    always #5 CLK = ~CLK;

    initial
    begin
        CLK = 0;
        RESET = 1;
        EN = 0;
        D = 4'b0000;

        #10 RESET = 0;

        D = 4'b1010;
        EN = 1;

        #10 EN = 0;
        D = 4'b1111;

        #10 EN = 1;
        D = 4'b1100;

        #10 $finish;
    end

    initial
    begin
        $monitor("Time=%0t | CLK=%b | RESET=%b | EN=%b | D=%b | Q=%b",
                 $time, CLK, RESET, EN, D, Q);
    end

endmodule