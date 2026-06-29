`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    tb_gray_counter
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: Testbench for gray_counter module
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module tb_gray_counter;

parameter WIDTH = 4;
reg clk, rst;
wire [WIDTH:0] gray;

gray_counter #(WIDTH) uut (
    .clk(clk),
    .rst(rst),
    .gray(gray)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    // Initialize signals
    clk = 0; rst = 1;
    
    // Reset the counter
    #10 rst = 0;
    
    // Observe counting behavior
    #100;
    
    // Apply reset again in between
    #10 rst = 1;
    #10 rst = 0;
    
    // Run the counter again
    #100;
    
    $stop;
end

endmodule // tb_gray_counter