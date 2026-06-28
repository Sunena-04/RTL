module tb_universal_shift_register;
    reg clk, rst;
    reg [1:0] mode;
    reg [3:0] parallel_in;
    reg serial_in_left, serial_in_right;
    wire [3:0] parallel_out;    
    universal_shift_register #(.WIDTH(4)) uut(clk, rst, mode,
           parallel_in, serial_in_left, serial_in_right, parallel_out);    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0,tb_universal_shift_register);
        rst = 1; mode = 0; parallel_in = 0; serial_in_left = 0; serial_in_right = 0;
        #15 rst = 0;     
        #10 mode = 2'b11; parallel_in = 4'b1010;
        #10 mode = 2'b00;
        #10 mode = 2'b01; serial_in_left = 1;
        #10 serial_in_left = 0;
        #10 mode = 2'b10; serial_in_right = 1;
        #10 serial_in_right = 0;        
        #50 $finish;
    end
endmodule