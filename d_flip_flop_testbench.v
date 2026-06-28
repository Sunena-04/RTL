module tb_d_flipflop;
    reg clk, rst, d;
    wire q, q_bar;
    d_flipflop uut(clk, rst, d, q, q_bar);
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end 
    initial begin
       $dumpfile("dump.vcd");
      $dumpvars(0, tb_d_flipflop);
        rst = 1; d = 0;
        #10 rst = 0;      
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 1;
        #10 d = 0;
        #10 $finish;
    end
endmodule
