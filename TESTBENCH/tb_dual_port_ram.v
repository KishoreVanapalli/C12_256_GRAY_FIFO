`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    tb_dual_port_ram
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
module tb_dual_port_ram;

parameter DATA_WIDTH = 8;
parameter ADDR_WIDTH = 4;
parameter DEPTH = 16;

reg clk, we;
reg [ADDR_WIDTH-1:0] waddr, raddr;
reg [DATA_WIDTH-1:0] din;
wire [DATA_WIDTH-1:0] dout;

dual_port_ram #(DATA_WIDTH, ADDR_WIDTH, DEPTH) uut (
    .clk(clk),
    .we(we),
    .waddr(waddr),
    .raddr(raddr),
    .din(din),
    .dout(dout)
);

// Clock generation
always #5 clk = ~clk;
integer i;    

initial begin

clk = 0; we = 0; waddr = 0; raddr = 0; din = 0;

// Write all locations with random values
we = 1;
for (i = 0; i < DEPTH; i = i + 1) begin
    #10 waddr = i; din = $random;
end
we = 0;

// Read all locations
for (i = 0; i < DEPTH; i = i + 1) begin
    #10 raddr = i;
end

#50;
$stop;
end
    
endmodule // tb_dual_port_ram