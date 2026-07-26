`timescale 1ns/1ps
module tb_ahb_lite;
    reg         HCLK, HRESETn;
    reg         HSEL, HWRITE;
    reg  [31:0] HADDR, HWDATA;
    reg  [1:0]  HTRANS;
    reg  [2:0]  HSIZE;
    wire [31:0] HRDATA;
    wire        HREADYOUT;
    wire [1:0]  HRESP;
    ahb_lite_slave dut (
        .HCLK      (HCLK),
        .HRESETn   (HRESETn),
        .HSEL      (HSEL),
        .HADDR     (HADDR),
        .HWDATA    (HWDATA),
        .HWRITE    (HWRITE),
        .HTRANS    (HTRANS),
        .HSIZE     (HSIZE),
        .HRDATA    (HRDATA),
        .HREADYOUT (HREADYOUT),
        .HRESP     (HRESP)
    );

    initial HCLK = 0;
    always #5 HCLK = ~HCLK;

    // Tasks to drive AHB transfers
    task do_write;
        input [31:0] addr, data;
        input [2:0]  size;
        begin
            @(posedge HCLK);
            HSEL   = 1;
            HTRANS = 2'b10;          // NONSEQ
            HWRITE = 1;
            HADDR  = addr;
            HWDATA = data;
            HSIZE  = size;
            @(posedge HCLK);
            // Wait for slave to accept (HREADYOUT is always 1 here)
            #1;
            // Drive IDLE on next cycle
            HSEL   = 0;
            HTRANS = 2'b00;
        end
    endtask

    task do_read;
        input [31:0] addr;
        input [2:0]  size;
        begin
            @(posedge HCLK);
            HSEL   = 1;
            HTRANS = 2'b10;
            HWRITE = 0;
            HADDR  = addr;
            HSIZE  = size;
            @(posedge HCLK);         // slave samples address
            @(posedge HCLK);         // slave drives data (pipeline delay)
            #1;
            $display("READ  addr=%0h  data=%0h  resp=%b", addr, HRDATA,
                     HRESP);
            HSEL   = 0;
            HTRANS = 2'b00;
        end
    endtask

    initial begin
        $display("=== AHB‑Lite Slave Testbench ===");
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_ahb_lite);

        // Reset
        HRESETn = 0;
        HSEL    = 0;
        HTRANS  = 2'b00;
        HWRITE  = 0;
        HADDR   = 0;
        HWDATA  = 0;
        HSIZE   = 2'b10;   // word
        #20;
        HRESETn = 1;
        @(posedge HCLK);
        #1;

        // ---- Word transfers ----
        do_write(32'h00, 32'h12345678, 2'b10);
        do_read(32'h00, 2'b10);          // expected: 12345678

        do_write(32'h04, 32'hAABBCCDD, 2'b10);
        do_read(32'h04, 2'b10);          // expected: AABBCCDD

        // ---- Halfword transfers ----
        do_write(32'h08, 32'h0000FFFF, 2'b01);
        do_read(32'h08, 2'b01);          // expected: 0000FFFF
        do_read(32'h08, 2'b10);          // expected: 0000FFFF

        do_write(32'h0A, 32'h0000AAAA, 2'b01);
        do_read(32'h0A, 2'b01);          // expected: 0000AAAA

        // ---- Byte transfers ----
        do_write(32'h0C, 32'h00000055, 2'b00);
        do_read(32'h0C, 2'b00);          // expected: 00000055
        do_read(32'h0C, 2'b10);          // expected: 00000055

        do_write(32'h0F, 32'h000000AA, 2'b00);
        do_read(32'h0F, 2'b00);          // expected: 000000AA

        // ---- Misaligned word (should error) ----
        do_write(32'h01, 32'h12345678, 2'b10);
        @(posedge HCLK);
        #1;
        $display("Misaligned write: HRESP=%b", HRESP);
        do_read(32'h00, 2'b10);          // data at 0x00 should still be 12345678

        // ---- Out‑of‑range (should error) ----
        do_write(32'h400, 32'hDEADBEEF, 2'b10);
        @(posedge HCLK);
        #1;
        $display("Out‑of‑range write: HRESP=%b", HRESP);
        do_read(32'h00, 2'b10);          // data unchanged

        // ---- Byte lane merge test ----
        do_write(32'h10, 32'hFFFFFFFF, 2'b10);
        do_write(32'h12, 32'h000000AA, 2'b00);   // only byte at offset 2
        do_read(32'h10, 2'b10);          // expected: FFAAFFFF

        do_write(32'h14, 32'h0000ABCD, 2'b01);
        do_read(32'h14, 2'b10);          // expected: 0000ABCD

        #20;
        $finish;
    end
endmodule