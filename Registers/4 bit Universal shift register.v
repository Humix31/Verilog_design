module universal_shift_register (
    input [3:0] D,
    input CLK,
    input RESET,
    input S1,
    input S0,
    input LEFT_IN,
    input RIGHT_IN,
    output reg [3:0] Q
);

    always @(posedge CLK)
    begin
        if (RESET)
            Q <= 4'b0000;

        else
        begin
            case ({S1, S0})

                2'b00: Q <= Q;                    // Hold

                2'b01: Q <= {RIGHT_IN, Q[3:1]};   // Shift Right

                2'b10: Q <= {Q[2:0], LEFT_IN};    // Shift Left

                2'b11: Q <= D;                    // Parallel Load

            endcase
        end
    end

endmodule


