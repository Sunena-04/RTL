module johnson_counter #(
    parameter WIDTH = 4
) (
    input clk,
    input rst,
    output reg [WIDTH-1:0] count
);
    always @(posedge clk or posedge rst) begin
        if(rst)
            count <= 0;
        else
            count <= {count[WIDTH-2:0], ~count[WIDTH-1]};
    end
endmodule