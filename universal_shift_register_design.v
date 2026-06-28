module universal_shift_register #(
    parameter WIDTH = 4
) (
    input clk,
    input rst,
    input [1:0] mode,
    input [WIDTH-1:0] parallel_in,
    input serial_in_left,
    input serial_in_right,
    output reg [WIDTH-1:0] parallel_out
);
    always @(posedge clk or posedge rst) begin
        if(rst)
            parallel_out <= 0;
        else begin
            case(mode)
                2'b00: parallel_out <= parallel_out;
                2'b01: parallel_out <= {parallel_out[WIDTH-2:0], 
                                        serial_in_left};
                2'b10: parallel_out <= {serial_in_right, 
                                        parallel_out[WIDTH-1:1]};
                2'b11: parallel_out <= parallel_in;
                default: parallel_out <= parallel_out;
            endcase
        end
    end
endmodule