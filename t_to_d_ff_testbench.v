module tb_t_to_d;
    reg clk, rst, d;
    wire q, q_bar;  
    t_to_d uut(.clk(clk), .rst(rst), .d(d), .q(q), .q_bar(q_bar));   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end   
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_t_to_d);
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