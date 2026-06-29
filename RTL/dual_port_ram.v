`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    dual_port_ram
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
module dual_port_ram #(parameter DATA_WIDTH = 8, ADDR_WIDTH = 4, DEPTH = 16) (
 				        clk,we,waddr, raddr,din,dout);

// Prot Declartion
input 				        clk;
input  				        we;
input  [ADDR_WIDTH-1:0]     waddr,raddr;
input  [DATA_WIDTH-1:0]     din;
output [DATA_WIDTH-1:0]     dout;


// Data Type ..
wire 			       clk,we;
wire  [ADDR_WIDTH-1:0] waddr,rdaddr;
wire  [DATA_WIDTH-1:0] din;

reg   [DATA_WIDTH-1:0] dout;
reg   [DATA_WIDTH-1:0] mem [0:DEPTH-1];
   
// Code Starts Here    
always @(posedge clk) begin
    if (we)
        mem[waddr] <= din;
    dout <= mem[raddr];
end

endmodule //dual_port_ram