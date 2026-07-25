module tb;
  reg clk;
  reg rst;
  reg start;
  wire awvalid;
  wire wvalid;
  wire arvalid;
  wire rready;
  wire awready;
  wire wready;
  wire arready;
  wire rvalid;
  wire [31:0] awaddr;
  wire [31:0] araddr;
  wire [31:0] wdata;
  wire [31:0] rdata;
// Master
axi_master M(
    .clk(clk),
    .rst(rst),
    .start(start),
    .awvalid(awvalid),
    .wvalid(wvalid),
    .arvalid(arvalid),
    .rready(rready),
    .awaddr(awaddr),
    .wdata(wdata),
    .araddr(araddr),
    .awready(awready),
    .wready(wready),
    .arready(arready),
    .rvalid(rvalid),
    .rdata(rdata)
);
// Slave
axi_slave S(
    .clk(clk),
    .awvalid(awvalid),
    .wvalid(wvalid),
    .arvalid(arvalid),
    .rready(rready),
    .awaddr(awaddr),
    .wdata(wdata),
    .araddr(araddr),
    .awready(awready),
    .wready(wready),
    .arready(arready),
    .rvalid(rvalid),
    .rdata(rdata)
);
always #5 clk = ~clk;
initial begin
  $dumpfile("dump.vcd");
  $dumpvars(0,tb);
    $display("TIME\tSTART\tAWVALID\tWVALID\tARVALID\tRVALID\tRDATA");
    $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%h",
             $time,start,awvalid,wvalid,arvalid,rvalid,rdata);
    clk = 0;
    rst = 1;
    start = 0;
    #10 rst = 0;
    // Transaction 1
    #10 start = 1;
    #10 start = 0;
    // Transaction 2
    #20 start = 1;
    #10 start = 0;
    // Transaction 3
    #20 start = 1;
    #10 start = 0;
    #50 $finish;
end
endmodule