`timescale 1ns/1ps
module sync_fifo_tb;
    reg clk, reset;
    reg wr_en, rd_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire full, empty;
    sync_fifo DUT (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;
        #10 reset = 0;
        @(negedge clk);
        wr_en = 1;
        data_in = 8'h11;
        @(negedge clk);
        data_in = 8'h22;
        @(negedge clk);
        data_in = 8'h33;
        @(negedge clk);
        wr_en = 0;
        rd_en = 1;
        repeat (3)
        begin
            @(posedge clk);
            #1;
            $display("Data Out = %h", data_out);
        end
        @(negedge clk);
        rd_en = 0;

        #20 $finish;
    end
    initial
    begin
        $monitor(
            "Time=%0t | FULL=%b | EMPTY=%b",
            $time, full, empty
        );
    end
endmodule