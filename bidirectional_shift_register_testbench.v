module tb_bidirectional_shift_register;
    reg clk, rst, dir, load;
    reg [3:0] data_in;
    reg serial_in;
    wire [3:0] data_out;    
    bidirectional_shift_register #(.WIDTH(4)) uut(clk, rst,
                     dir, load, data_in, serial_in, data_out);    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_bidirectional_shift_register);
        rst = 1; dir = 0; load = 0; data_in = 0; serial_in = 0;
        #15 rst = 0;        
        #10 load = 1; data_in = 4'b1010;
        #10 load = 0;
        #10 dir = 0; serial_in = 1;
        #10 serial_in = 0;
        #10 dir = 1; serial_in = 0;
        #10 serial_in = 1;
        #50 $finish;
    end
endmodule