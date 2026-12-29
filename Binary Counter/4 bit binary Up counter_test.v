module tb;
    reg CLK;
    reg RESET;
    wire [3:0] COUNT;
    binary_up_counter uut (
        .CLK(CLK),
        .RESET(RESET),
        .COUNT(COUNT));
    always #5 CLK = ~CLK;
    initial
    begin
        CLK = 0;
        RESET = 1;
        #10 RESET = 0;
         #180 RESET = 1;
         #10 RESET = 0;
         #50 $finish;
    end
    initial
    begin
        $monitor("Time=%0t | RESET=%b | COUNT=%b | DECIMAL=%d",
                 $time, RESET, COUNT, COUNT);
    end
endmodule