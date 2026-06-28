module bidirectional_shift_register #(
    parameter WIDTH = 4
) (
    input clk,
    input rst,
    input dir,
    input load,
    input [WIDTH-1:0] data_in,
    input serial_in,
    output reg [WIDTH-1:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if(rst)
            data_out <= 0;
        else if(load)
            data_out <= data_in;
        else if(dir)
            data_out <= {data_out[WIDTH-2:0], serial_in};
        else
            data_out <= {serial_in, data_out[WIDTH-1:1]};
    end
endmodule