module tb_mod_n_counter;
    reg clk, rst;
    wire [2:0] count;
    wire rollover;    
    mod_n_counter #(.N(7), .WIDTH(3)) uut(clk, rst, count, rollover);   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_mod_n_counter);
        rst = 1;
        #15 rst = 0;
        #200 $finish;
    end
endmodule