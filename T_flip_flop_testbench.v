module tb_t_flipflop;
    reg clk, rst, t;
    wire q, q_bar;  
    t_flipflop uut(clk, rst, t, q, q_bar);  
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, tb_t_flipflop);
        rst = 1; t = 0;
        #10 rst = 0;     
        #10 t = 0;
        #10 t = 1;
        #10 t = 1;
        #10 t = 0;
        #10 t = 1;
        #10 $finish;
    end
endmodule