//==============================
// AXI4-Lite Master
//==============================
module axi_master(
    input clk,
    input rst,
    input start,
    output reg awvalid,
    output reg wvalid,
    output reg arvalid,
    output reg rready,
    output reg [31:0] awaddr,
    output reg [31:0] wdata,
    output reg [31:0] araddr,
    input awready,
    input wready,
    input arready,
    input rvalid,
    input [31:0] rdata
);
always @(posedge clk) begin
    if(rst) begin
        awvalid <= 0;
        wvalid  <= 0;
        arvalid <= 0;
        rready  <= 0;
        awaddr  <= 0;
        araddr  <= 0;
        wdata   <= 0;
    end
    else if(start) begin
        // Write
        awaddr  <= 32'h00000004;
        wdata   <= 32'h12345678;
        awvalid <= 1;
        wvalid  <= 1;
        // Read
        araddr  <= 32'h00000004;
        arvalid <= 1;
        rready  <= 1;
    end
    else begin
        if(awready && wready) begin
            awvalid <= 0;
            wvalid  <= 0;
        end
        if(arready && rvalid) begin
            arvalid <= 0;
            rready  <= 0;
        end
    end
end
endmodule

//==============================
// AXI4-Lite Slave
//==============================
module axi_slave(
    input clk,
    input awvalid,
    input wvalid,
    input arvalid,
    input rready,
    input [31:0] awaddr,
    input [31:0] wdata,
    input [31:0] araddr,
    output reg awready,
    output reg wready,
    output reg arready,
    output reg rvalid,
    output reg [31:0] rdata
);
reg [31:0] mem[0:15];
always @(posedge clk) begin
    awready <= 0;
    wready  <= 0;
    arready <= 0;
    rvalid  <= 0;
    // Write
    if(awvalid && wvalid) begin
        mem[awaddr[5:2]] <= wdata;
        awready <= 1;
        wready  <= 1;
    end
    // Read
    if(arvalid) begin
        arready <= 1;
        rvalid  <= 1;
        rdata   <= mem[araddr[5:2]];
    end
end
endmodule