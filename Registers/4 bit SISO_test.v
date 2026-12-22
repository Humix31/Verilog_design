module tb;

reg SI, CLK;
wire [3:0] Q;

shift_register_4bit uut (
    .SI(SI),
    .CLK(CLK),
    .Q(Q)
);

always #5 CLK = ~CLK;

initial begin
    CLK = 0;
    SI = 0;

    #2 SI = 1;
    #10 SI = 0;
    #10 SI = 1;
    #10 SI = 1;
    #10 SI = 0;

    #20 $finish;
end

initial begin
    $monitor("Time=%0t | CLK=%b | SI=%b | Q=%b",
             $time, CLK, SI, Q);
end

endmodule