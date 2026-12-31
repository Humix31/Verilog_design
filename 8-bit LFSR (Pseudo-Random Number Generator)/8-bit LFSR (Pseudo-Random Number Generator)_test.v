`timescale 1ns/1ps
module lfsr_8bit_tb;
    reg clk;
    reg reset;
    reg enable;
    wire [7:0] lfsr;
    lfsr_8bit DUT (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .lfsr(lfsr)
    );
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        reset = 1;
        enable = 0;
        #10 reset = 0;
        enable = 1;
         #300;
         enable = 0;
         #50 $finish;
    end
    initial
    begin
        $monitor("Time=%0t | LFSR=%b",
                 $time, lfsr);
    end
endmodule