`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    tb_async_gray_code_fifo
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: Testbench for async_gray_code_fifo module
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module tb_async_gray_code_fifo;

parameter DATA_WIDTH = 8;
parameter ADDR_WIDTH = 4;
parameter DEPTH = 16;

reg wclk, rclk, rst, wr_en, rd_en;
reg [DATA_WIDTH-1:0] din;
wire [DATA_WIDTH-1:0] dout;
wire full, empty, write_threshold, read_threshold;

async_gray_code_fifo #(DATA_WIDTH, ADDR_WIDTH, DEPTH) uut (
    .wclk(wclk),
    .rclk(rclk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .din(din),
    .dout(dout),
    .full(full),
    .empty(empty),
    .write_threshold(write_threshold),
    .read_threshold(read_threshold)
);

// Clock generation
always #5 wclk = ~wclk;
always #7 rclk = ~rclk;

integer i;

initial begin
    
    wclk = 0; rclk = 0; rst = 1; wr_en = 0; rd_en = 0; din = 0;
    #10 rst = 0;
    
    // Write data until threshold
    wr_en = 1;
    for (i = 0; i < DEPTH; i = i + 1) begin
        #10 din = $random;
    end
    wr_en = 0;
    
    // Read data until threshold
    rd_en = 1;
    for (i = 0; i < DEPTH; i = i + 1) begin
        #14;
    end
    rd_en = 0;
    
    #50;
    $stop;
end
    
endmodule // tb_async_gray_code_fifo
