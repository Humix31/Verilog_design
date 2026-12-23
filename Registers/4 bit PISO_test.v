module tb;

reg [3:0] P;
reg CLK, LOAD, RESET;
wire [3:0] Q;
wire Serial_Out;

piso_shift_register uut (
    .P(P),
    .CLK(CLK),
    .LOAD(LOAD),
    .RESET(RESET),
    .Q(Q),
    .Serial_Out(Serial_Out)
);

always #5 CLK = ~CLK;

initial begin

    CLK = 0;
    RESET = 1;
    LOAD = 0;
    P = 4'b0000;

    #10 RESET = 0;

    #5 P = 4'b1011;
       LOAD = 1;

    #10 LOAD = 0;

    #40 $finish;

end

initial begin
    $monitor("Time=%0t | LOAD=%b | P=%b | Q=%b | Serial_Out=%b",
             $time, LOAD, P, Q, Serial_Out);
end

endmodule