// T Flip-Flop with Asynchronous Set
module t_flipflop_set (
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
            q_reg <= 1'b1;    // Initialize to 1 for down counter
        else
            q_reg <= t ^ q_reg;
    end
endmodule

// 4-Bit Asynchronous Down Counter
// Counts from 15 down to 0
// Each stage toggles on positive edge of previous stage output
module async_down_counter (
    input clk,
    input rst,
    output [3:0] count,
    output [3:0] count_bar
);
    wire q0, q1, q2, q3;
    wire q0_bar, q1_bar, q2_bar, q3_bar;
    
    // For down counter: use positive edge of q
    // All T inputs tied to 1
    t_flipflop_set ff0(.clk(clk), .rst(rst), .t(1'b1), .q(q0), .q_bar(q0_bar));
    t_flipflop_set ff1(.clk(q0), .rst(rst), .t(1'b1), .q(q1), .q_bar(q1_bar));
    t_flipflop_set ff2(.clk(q1), .rst(rst), .t(1'b1), .q(q2), .q_bar(q2_bar));
    t_flipflop_set ff3(.clk(q2), .rst(rst), .t(1'b1), .q(q3), .q_bar(q3_bar));
    
    assign count = {q3, q2, q1, q0};
    assign count_bar = {q3_bar, q2_bar, q1_bar, q0_bar};
endmodule