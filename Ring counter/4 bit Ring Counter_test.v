
module tb;
    reg CLK;
    reg RESET;
    wire [3:0] Q;
    ring_counter uut (
        .CLK(CLK),
        .RESET(RESET),
        .Q(Q)
    );
    always #5 CLK = ~CLK;
    initial
    begin
        CLK = 0;
        RESET = 1;

        #10 RESET = 0;

        #50 $finish;
    end
    initial
    begin
        $monitor("Time=%0t | RESET=%b | Q=%b",
                 $time, RESET, Q);
    end

endmodule