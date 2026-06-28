module tb_freq_divider;
    reg clk_100mhz, rst;
    wire clk_25mhz;    
   freq_divider uut(clk_100mhz, rst, clk_25mhz);    
    initial begin
        clk_100mhz = 0;
        forever #5 clk_100mhz = ~clk_100mhz;
    end   
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_freq_divider);
        rst = 1;
        #15 rst = 0;
        #500 $finish;
    end
endmodule