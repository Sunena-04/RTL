module t_flipflop (
    input clk,
    input rst,
    input t,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;   
    always @(posedge clk or posedge rst) begin
        if(rst)
            q <= 1'b0;
        else
            q <= t ^ q;
    end
endmodule