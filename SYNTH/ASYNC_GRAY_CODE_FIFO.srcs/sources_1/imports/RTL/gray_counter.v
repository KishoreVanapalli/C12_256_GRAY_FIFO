`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    gray_counter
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
module gray_counter #(parameter WIDTH = 4) (clk, rst, incr ,gray);

// Port Declatration 
input            clk,rst;
input            incr;
output [WIDTH:0] gray;

// Data Type 
wire          clk,rst;
reg [WIDTH:0] gray;
reg [WIDTH:0] binary;

// Code Starts
always @(posedge clk or posedge rst) begin
	if (rst)
		binary <= 0;
    else if(incr)
        binary <= binary + 1;
	else
		binary <= binary;
    end
    
always @(binary)
    gray = {binary[WIDTH],binary[WIDTH-1:0] ^ (binary[WIDTH-1:0] >> 1)};
		
endmodule // gray_counter