module d_flipflop (
    input clk,
    input rst,
    input d,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;
    always @(posedge clk) begin
        if(rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule