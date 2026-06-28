module pipelined_alu (
    input clk,
    input rst,
    input [7:0] a, b,
    input [2:0] opcode,
    output reg [7:0] result,
    output reg ready
);
    reg [7:0] stage1_a, stage1_b;
    reg [2:0] stage1_op;
    reg [7:0] stage2_result;
    reg stage1_valid, stage2_valid;    
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            stage1_a <= 0; stage1_b <= 0;
            stage1_op <= 0; stage1_valid <= 0;
            stage2_result <= 0; stage2_valid <= 0;
            result <= 0; ready <= 0;
        end
        else begin
            stage1_a <= a;
            stage1_b <= b;
            stage1_op <= opcode;
            stage1_valid <= 1;           
            if(stage1_valid) begin
                case(stage1_op)
                    3'b000: stage2_result <= stage1_a + stage1_b;
                    3'b001: stage2_result <= stage1_a - stage1_b;
                    3'b010: stage2_result <= stage1_a & stage1_b;
                    3'b011: stage2_result <= stage1_a | stage1_b;
                    3'b100: stage2_result <= stage1_a ^ stage1_b;
                    default: stage2_result <= 0;
                endcase
                stage2_valid <= 1;
            end
            else
                stage2_valid <= 0;          
            if(stage2_valid) begin
                result <= stage2_result;
                ready <= 1;
            end
            else
                ready <= 0;
        end
    end
endmodule