create_clock -name wclk -period 10.0 [get_ports wclk]
create_clock -name rclk -period 14.0 [get_ports rclk]

# Set input and output delays
set_input_delay -clock wclk 1.0 [get_ports wr_en]
set_input_delay -clock rclk 1.0 [get_ports rd_en]
set_input_delay -clock wclk 1.0 [get_ports din]
set_output_delay -clock rclk 1.0 [get_ports dout]

# Set false paths for asynchronous clock domain crossings
set_false_path -from [get_clocks wclk] -to [get_clocks rclk]
set_false_path -from [get_clocks rclk] -to [get_clocks wclk]

# Set max delays for metastability handling
set_max_delay -from [get_ports wclk] -to [get_ports rclk] 5.0
set_max_delay -from [get_ports rclk] -to [get_ports wclk] 5.0

# Define multi-cycle paths if needed
set_multicycle_path 2 -setup -from [get_clocks wclk] -to [get_clocks rclk]
set_multicycle_path 1 -hold -from [get_clocks wclk] -to [get_clocks rclk]
set_multicycle_path 2 -setup -from [get_clocks rclk] -to [get_clocks wclk]
set_multicycle_path 1 -hold -from [get_clocks rclk] -to [get_clocks wclk]
