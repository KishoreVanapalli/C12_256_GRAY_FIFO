`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    async_gray_code_fifo
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module async_gray_code_fifo #(parameter DATA_WIDTH = 8, ADDR_WIDTH = 4, DEPTH = 16) (
			   wclk,rclk,rst,wr_en,rd_en,din,dout,full,empty,write_threshold,read_threshold);

// Port Declaration
input                   wclk,rclk,rst;
input                   wr_en,rd_en;
input  [DATA_WIDTH-1:0] din;
output [DATA_WIDTH-1:0] dout;
output                  full,empty;
output                  write_threshold,read_threshold;

// Data Type 
wire                  wclk,rclk,rst;
wire                  wr_en,rd_en;
wire [DATA_WIDTH-1:0] din;
wire [DATA_WIDTH-1:0] dout;
wire                  full, empty;

wire [ADDR_WIDTH:0]  wgray, rgray, wbin, rbin;
wire [ADDR_WIDTH:0]  wgray_sync, rgray_sync;
reg  [ADDR_WIDTH-1:0] waddr, raddr;

wire we = wr_en & ~full;
wire re = rd_en & ~empty;

// Instansiation Of Dual Port Ram
dual_port_ram #(DATA_WIDTH, ADDR_WIDTH, DEPTH) ram (
    .clk(wclk), .we(we), .waddr(waddr), .raddr(raddr), .din(din), .dout(dout)
);

// Instasiation of Gray Counter
gray_counter #(ADDR_WIDTH) wptr (.clk(wclk), .rst(rst), .incr(wr_en), .gray(wgray));
gray_counter #(ADDR_WIDTH) rptr (.clk(rclk), .rst(rst), .incr(rd_en), .gray(rgray));

// Instasiation of Sync
sync #(ADDR_WIDTH+1) sync_w2r (.clk(rclk), .rst(rst), .async(wgray), .sync(wgray_sync));
sync #(ADDR_WIDTH+1) sync_r2w (.clk(wclk), .rst(rst), .async(rgray), .sync(rgray_sync));

assign full = (wgray == {~rgray_sync[ADDR_WIDTH], rgray_sync[ADDR_WIDTH-1:0]});
assign empty = (wgray_sync == rgray);

always @(posedge wclk or posedge rst) if (rst) waddr <= 0; else if (we) waddr <= waddr + 1;
always @(posedge rclk or posedge rst) if (rst) raddr <= 0; else if (re) raddr <= raddr + 1;

assign write_threshold = (waddr >= (DEPTH * 9 / 10));
assign read_threshold  = (raddr >= (DEPTH * 9 / 10));
	
endmodule //async_gray_code_fifo