module tb_johnson_counter;
    reg clk, rst;
    wire [3:0] count;    
    johnson_counter #(.WIDTH(4)) uut(clk, rst, count);    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_johnson_counter);
        rst = 1;
        #15 rst = 0;
        #200 $finish;
    end
endmodule