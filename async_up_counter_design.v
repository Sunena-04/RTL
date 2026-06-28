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

// 4-Bit Asynchronous Up Counter
// Counts from 0 to 15
// Each stage toggles on negative edge of previous stage output
module async_up_counter (
    input clk,
    input rst,
    output [3:0] count,
    output [3:0] count_bar
);
    wire q0, q1, q2, q3;
    wire q0_bar, q1_bar, q2_bar, q3_bar;
    // All T inputs tied to 1 for toggle operation
    t_flipflop ff0(.clk(clk), .rst(rst), .t(1'b1), .q(q0), .q_bar(q0_bar));
    t_flipflop ff1(.clk(q0_bar), .rst(rst), .t(1'b1), .q(q1), .q_bar(q1_bar));
    t_flipflop ff2(.clk(q1_bar), .rst(rst), .t(1'b1), .q(q2), .q_bar(q2_bar));
    t_flipflop ff3(.clk(q2_bar), .rst(rst), .t(1'b1), .q(q3), .q_bar(q3_bar));    
    assign count = {q3, q2, q1, q0};
    assign count_bar = {q3_bar, q2_bar, q1_bar, q0_bar};
endmodule