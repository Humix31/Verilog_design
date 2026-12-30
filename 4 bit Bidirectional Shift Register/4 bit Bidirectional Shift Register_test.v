`timescale 1ns/1ps
module bidirectional_shift_register_tb;
    reg clk, reset, left_right, enable, serial_in;
    wire [7:0] data;
    bidirectional_shift_register DUT (
        .clk(clk),
        .reset(reset),
        .left_right(left_right),
        .enable(enable),
        .serial_in(serial_in),
        .data(data)
    );
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        reset = 1;
        enable = 0;
        left_right = 1;
        serial_in = 1;
        #10 reset = 0;
        enable = 1;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #10 serial_in = 1;
        #10 serial_in = 0;
        left_right = 0;
        #10 serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #50 $finish;
    end
    initial
        $monitor("Time=%0t | Direction=%b | Data=%b",
                 $time, left_right, data);
endmodule