module bidirectional_shift_register (
    input wire clk,
    input wire reset,
    input wire left_right,
    input wire enable,
    input wire serial_in,
    output reg [7:0] data
);

    always @(posedge clk or posedge reset)
    begin
        if (reset)
            data <= 8'b00000000;

        else if (enable)
        begin
            if (left_right)
                data <= {data[6:0], serial_in};
            else
                data <= {serial_in, data[7:1]};
        end
    end

endmodule