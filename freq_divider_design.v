module freq_divider (
    input clk_100mhz,
    input rst,
    output reg clk_25mhz
);
    reg [1:0] counter;  
    always @(posedge clk_100mhz or posedge rst) begin
        if(rst) begin
            counter <= 2'b00;
            clk_25mhz <= 1'b0;
        end
        else if(counter == 2'b01) begin
            counter <= counter + 1;
            clk_25mhz <= ~clk_25mhz;
        end
        else if(counter == 2'b11) begin
            counter <= 2'b00;
            clk_25mhz <= ~clk_25mhz;
        end
        else
            counter <= counter + 1;
    end
endmodule