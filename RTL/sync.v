`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    sync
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
/////////////////////////////////////////////////////////////////////////////////
module sync #(parameter WIDTH = 5) (clk, rst,async,sync);

// Port Declaration;
input 			   clk, rst;
input  [WIDTH-1:0] async;
output [WIDTH-1:0] sync;

// Data Type 
wire              clk, rst; 
wire [WIDTH-1:0]  async;
reg  [WIDTH-1:0]  meta;
reg  [WIDTH-1:0]  sync;

// Code Starts	
always @(posedge clk or posedge rst) begin
    if (rst)
        {sync, meta} <= 0;
    else begin
        meta <= async;
        sync <= meta;
        end
    end
	
endmodule // sync