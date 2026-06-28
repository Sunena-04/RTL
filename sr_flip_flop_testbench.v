module tb_sr_flipflop;
    reg clk, rst, s, r;
    wire q, q_bar;
    sr_flipflop uut(clk, rst, s, r, q, q_bar);   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end 
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, tb_sr_flipflop);
        rst = 1; s = 0; r = 0;
        #10 rst = 0;        
        #10 s = 1; r = 0;
        #10 s = 0; r = 1;
        #10 s = 1; r = 1;
        #10 s = 0; r = 0;
        #10 s = 1; r = 0;
        #10 $finish;
    end
endmodule
