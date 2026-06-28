module pipelined_multiplier (
    input clk,
    input rst,
    input [3:0] a, b,
    output reg [7:0] product,
    output reg valid
);
    reg [3:0] stage1_a, stage1_b;
    reg stage1_valid;
    reg [7:0] stage2_pp0, stage2_pp1, stage2_pp2, stage2_pp3;
    reg stage2_valid;
    reg [7:0] stage3_sum;
    reg stage3_valid;  
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            stage1_a <= 0; stage1_b <= 0; stage1_valid <= 0;
            stage2_pp0 <= 0; stage2_pp1 <= 0; stage2_pp2 <= 0; stage2_pp3 <= 0;
            stage2_valid <= 0;
            stage3_sum <= 0; stage3_valid <= 0;
            product <= 0; valid <= 0;
        end
        else begin
            stage1_a <= a;
            stage1_b <= b;
            stage1_valid <= 1;            
            if(stage1_valid) begin
                stage2_pp0 <= stage1_b[0] ? {4'b0, stage1_a} : 8'b0;
                stage2_pp1 <= stage1_b[1] ? {3'b0, stage1_a, 1'b0} : 8'b0;
                stage2_pp2 <= stage1_b[2] ? {2'b0, stage1_a, 2'b0} : 8'b0;
                stage2_pp3 <= stage1_b[3] ? {1'b0, stage1_a, 3'b0} : 8'b0;
                stage2_valid <= 1;
            end
            else
                stage2_valid <= 0;            
            if(stage2_valid) begin
                stage3_sum <= stage2_pp0 + stage2_pp1 + stage2_pp2 + stage2_pp3;
                stage3_valid <= 1;
            end
            else
                stage3_valid <= 0;            
            if(stage3_valid) begin
                product <= stage3_sum;
                valid <= 1;
            end
            else
                valid <= 0;
        end
    end
endmodule