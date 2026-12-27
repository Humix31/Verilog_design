module tb;

    reg [3:0] D;
    reg CLK, RESET, S1, S0;
    reg LEFT_IN, RIGHT_IN;

    wire [3:0] Q;

    universal_shift_register uut (
        .D(D),
        .CLK(CLK),
        .RESET(RESET),
        .S1(S1),
        .S0(S0),
        .LEFT_IN(LEFT_IN),
        .RIGHT_IN(RIGHT_IN),
        .Q(Q)
    );

    always #5 CLK = ~CLK;

    initial
    begin
        CLK = 0;
        RESET = 1;
        S1 = 0;
        S0 = 0;
        D = 4'b0000;
        LEFT_IN = 0;
        RIGHT_IN = 0;
        #10 RESET = 0;
        D = 4'b1011;
        S1 = 1;
        S0 = 1;
        #10;
        S1 = 0;
        S0 = 1;
        RIGHT_IN = 1;
        #10;
        S1 = 1;
        S0 = 0;
        LEFT_IN = 0;
        #10;
        S1 = 0;
        S0 = 0;
        #10;
        $finish;
    end

    initial
    begin
        $monitor("Time=%0t | Mode=%b%b | D=%b | Q=%b",
                 $time, S1, S0, D, Q);
    end

endmodule