module tb_pipelined_multiplier;
    reg clk, rst;
    reg [3:0] a, b;
    wire [7:0] product;
    wire valid;   
    pipelined_multiplier uut(clk, rst, a, b, product, valid);   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end   
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_pipelined_multiplier);
        rst = 1; a = 0; b = 0;
        #15 rst = 0;        
        #10 a = 2; b = 3;
        #10 a = 2; b = 4;
        #10 a = 3; b = 3;
        #10 a = 2; b = 2;      
        #50 $finish;
    end
endmodule