module mod_n_counter #(
    parameter N = 10,
    parameter WIDTH = 4
) (
    input clk,
    input rst,
    output reg [WIDTH-1:0] count,
    output reg rollover
);
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            count <= 0;
            rollover <= 0;
        end
        else if(count == N-1) begin
            count <= 0;
            rollover <= 1;
        end
        else begin
            count <= count + 1;
            rollover <= 0;
        end
    end
endmodule