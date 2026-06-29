`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:       Praveen Bohra 
// 
// Create Date:    
// Design Name: 
// Module Name:    tb_async_gray_code_fifo_test2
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
`timescale 1ns / 1ps

module tb_async_gray_code_fifo_test2;
parameter DATA_WIDTH = 8;
parameter ADDR_WIDTH = 5;
parameter DEPTH = 32;

reg wclk, rclk, rst;
reg wr_en, rd_en;
reg [DATA_WIDTH-1:0] din;
wire [DATA_WIDTH-1:0] dout;
wire full, empty;
wire write_threshold, read_threshold;

// Instantiate the FIFO
async_gray_code_fifo #(DATA_WIDTH, ADDR_WIDTH, DEPTH) fifo (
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
always #5 wclk = ~wclk;  // 100 MHz write clock
always #7 rclk = ~rclk;  // 71.4 MHz read clock

initial begin
  wclk = 0; rclk = 0; rst = 1;
  wr_en = 0; rd_en = 0; din = 0;
  
  // Reset the FIFO
  #20 rst = 0;
  
  // Write data until FIFO is full
  repeat (DEPTH+1) begin
    @(posedge wclk);
    if (!full) begin
        wr_en = 1; 
	    din = din + 1;
    end else begin
      wr_en = 0;
    end
  end
  
  wr_en = 0;
  
  // Wait some cycles before reading
  #50;
  
  // Read data until FIFO is empty
  repeat (DEPTH) begin
    @(posedge rclk);
    if (!empty) begin
      rd_en = 1;
    end else begin
      rd_en = 0;
    end
  end
  
  rd_en = 0;
  
  // Write and Read together multiple times
  repeat (10) begin
    repeat (DEPTH/2) begin
      @(posedge wclk);
      if (!full) begin
        wr_en = 1;
        din = din + 1;
      end else begin
        wr_en = 0;
      end
    end
    
    wr_en = 0;
    
    repeat (DEPTH/2) begin
      @(posedge rclk);
      if (!empty) begin
        rd_en = 1;
      end else begin
        rd_en = 0;
      end
    end
    
    rd_en = 0;
    #20;
  end
  
  // Final wait and end
  #100;
  $finish;
end

// Monitor outputs
initial begin
  $monitor("%t: wr_en=%b rd_en=%b din=%h dout=%h full=%b empty=%b w_threshold=%b r_threshold=%b",
            $time, wr_en, rd_en, din, dout, full, empty, write_threshold, read_threshold);
end

endmodule //tb_async_gray_code_fifo_test2