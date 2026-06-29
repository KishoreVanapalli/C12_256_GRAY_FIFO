onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/wclk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/rst
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/wr_en
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/din
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/full
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/rclk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/empty
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/rd_en
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/dout
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/write_threshold
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo_test2/read_threshold
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {304341 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {2779350 ps}
