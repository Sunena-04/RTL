module tb_pipelined_alu;
    reg clk, rst;
    reg [7:0] a, b;
    reg [2:0] opcode;
    wire [7:0] result;
    wire ready;   
    pipelined_alu uut(clk, rst, a, b, opcode, result, ready);   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_pipelined_alu);
        rst = 1; a = 0; b = 0; opcode = 0;
        #15 rst = 0;       
        #10 a = 10; b = 5; opcode = 3'b000;
        #10 a = 10; b = 5; opcode = 3'b001;
        #10 a = 12; b = 3; opcode = 3'b010;
        #10 a = 12; b = 3; opcode = 3'b011;
        #10 a = 12; b = 3; opcode = 3'b100;       
        #50 $finish;
    end
endmodule