set_property SRC_FILE_INFO {cfile:W:/Srinivas_sir_2024_2025/PEC_2024_2025/PROJECTS_CODES/B1_ASYNC_FIFO/SYNTH/ASYNC_GRAY_CODE_FIFO.srcs/constrs_1/new/async_gray_fifo.xdc rfile:../../../ASYNC_GRAY_CODE_FIFO.srcs/constrs_1/new/async_gray_fifo.xdc id:1} [current_design]
set_property src_info {type:XDC file:1 line:15 export:INPUT save:INPUT read:READ} [current_design]
set_max_delay -from [get_ports wclk] -to [get_ports rclk] 5.0
set_property src_info {type:XDC file:1 line:16 export:INPUT save:INPUT read:READ} [current_design]
set_max_delay -from [get_ports rclk] -to [get_ports wclk] 5.0
set_property src_info {type:XDC file:1 line:20 export:INPUT save:INPUT read:READ} [current_design]
set_multicycle_path 1 -hold -from [get_clocks wclk] -to [get_clocks rclk]
set_property src_info {type:XDC file:1 line:22 export:INPUT save:INPUT read:READ} [current_design]
set_multicycle_path 1 -hold -from [get_clocks rclk] -to [get_clocks wclk]
