// T Flip-Flop Module
module t_flipflop (
    input clk,
    input rst,
    input t,
    output q,
    output q_bar
);
    reg q_reg;     
    assign q = q_reg;
    assign q_bar = ~q_reg;
    
    always @(posedge clk or posedge rst) begin
        if(rst)
            q_reg <= 1'b0;
        else
            q_reg <= t ^ q_reg;
    end
endmodule
// T to D Flip-Flop Conversion
module t_to_d (
    input clk,
    input rst,
    input d,
    output q,      
    output q_bar
);
    wire t;
    wire q_internal; 
    assign t = d ^ q_internal;
    assign q = q_internal;
    assign q_bar = ~q_internal;
    t_flipflop tff(
        .clk(clk),
        .rst(rst),
        .t(t),
        .q(q_internal)
    );
endmodule