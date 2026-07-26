module ahb_lite_slave (
    input         HCLK,
    input         HRESETn,
    input         HSEL,
    input  [31:0] HADDR,
    input  [31:0] HWDATA,
    input         HWRITE,
    input  [1:0]  HTRANS,
    input  [2:0]  HSIZE,          
    output reg [31:0] HRDATA,
    output reg        HREADYOUT, 
    output reg [1:0]  HRESP
);
    reg [31:0] mem [0:255];
    // Address decoding
    wire [7:0] word_addr = HADDR[9:2];  
    wire [1:0] byte_off  = HADDR[1:0];   
    // Range check: only addresses 0x000–0x3FF are valid
    wire addr_ok = (HADDR[31:10] == 22'b0);
    // Alignment check for word and halfword
    wire align_ok = (HSIZE == 2'b10) ? (byte_off == 2'b00) :
                    (HSIZE == 2'b01) ? (byte_off[0] == 1'b0) :
                    1'b1;  
    // Error if address out of range or misaligned
    wire error = !addr_ok || !align_ok;
    // Byte enables based on HSIZE and byte offset
    wire [3:0] byte_en;
    assign byte_en = (HSIZE == 2'b10) ? 4'b1111 :
                     (HSIZE == 2'b01) ? (byte_off[1] ? 4'b1100 : 4'b0011) :
                     (HSIZE == 2'b00) ? (4'b0001 << byte_off) : 4'b0000;

    // Valid transfer: HSEL and NONSEQ/SEQ
    wire valid = HSEL && HTRANS[1];
    // Pipeline registers to break timing paths and avoid race conditions
    reg        valid_r, error_r;
    reg [7:0]  addr_r;
    reg [3:0]  be_r;
    reg [31:0] wdata_r;
    reg        write_r;
    always @(posedge HCLK or negedge HRESETn) begin
        if (!HRESETn) begin
            // Reset state
            HREADYOUT <= 1'b1;
            HRESP     <= 2'b00;
            HRDATA    <= 32'd0;
            valid_r   <= 1'b0;
            error_r   <= 1'b0;
            addr_r    <= 8'd0;
            be_r      <= 4'd0;
            wdata_r   <= 32'd0;
            write_r   <= 1'b0;
            for (integer i=0; i<256; i=i+1)
                mem[i] <= 32'd0;
        end else begin
            // Stage 1: sample the incoming transfer
            valid_r <= valid;
            addr_r  <= word_addr;
            be_r    <= byte_en;
            wdata_r <= HWDATA;
            write_r <= HWRITE;
            error_r <= error;
            // Default outputs (zero‑wait, no error)
            HREADYOUT <= 1'b1;
            HRESP     <= 2'b00;
            HRDATA    <= 32'd0;
            // Stage 2: perform the sampled operation
            if (valid_r) begin
                if (error_r) begin
                    HRESP <= 2'b01;          // ERROR response
                end else if (write_r) begin
                    // Byte‑lane merge
                    if (be_r[0]) mem[addr_r][ 7: 0] <= wdata_r[ 7: 0];
                    if (be_r[1]) mem[addr_r][15: 8] <= wdata_r[15: 8];
                    if (be_r[2]) mem[addr_r][23:16] <= wdata_r[23:16];
                    if (be_r[3]) mem[addr_r][31:24] <= wdata_r[31:24];
                end else begin
                    HRDATA <= mem[addr_r];
                end
            end
        end
    end
endmodule