module tb_jk_flipflop;
    reg clk, rst, j, k;
    wire q, q_bar;
    jk_flipflop uut(clk, rst, j, k, q, q_bar);   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, tb_jk_flipflop);
        rst = 1; j = 0; k = 0;
        #10 rst = 0;        
        #10 j = 1; k = 0;
        #10 j = 0; k = 1;
        #10 j = 1; k = 1;
        #10 j = 1; k = 1;
        #10 j = 0; k = 0;
        #10 $finish;
    end
endmodule
