module tb_async_up_counter;
    reg clk, rst;
    wire [3:0] count;
    wire [3:0] count_bar;    
    async_up_counter uut(
        .clk(clk),
        .rst(rst),
        .count(count),
        .count_bar(count_bar)
    );    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end    
    initial begin
        $display("====================================");
        $display("4-Bit Asynchronous Up Counter Test");
        $display("====================================");
        $display("Time\tCount\tBinary\tCount_bar");
        $display("------------------------------------");        
        rst = 1;
        #15 rst = 0;        
        // Run for 30 clock cycles
        #100;        
        $display("------------------------------------");
        $display("Simulation Complete");
        $finish;
    end    
    // Monitor and display changes
    always @(posedge clk) begin
        $display("%0t\t%d\t%b\t%b", $time, count, count, count_bar);
    end
endmodule