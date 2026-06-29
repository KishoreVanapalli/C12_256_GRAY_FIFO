onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/rst
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/rclk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/wr_en
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/rd_en
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/din
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/wclk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/dout
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/full
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/empty
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/write_threshold
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/read_threshold
add wave -noupdate -divider {New Divider}
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/waddr
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/wclk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/din
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rclk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/raddr
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/dout
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rst
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/wr_en
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rd_en
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/write_threshold
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/read_threshold
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/empty
add wave -noupdate -radix unsigned -childformat {{{/tb_async_gray_code_fifo/uut/rgray[4]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/rgray[3]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/rgray[2]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/rgray[1]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/rgray[0]} -radix unsigned}} -subitemconfig {{/tb_async_gray_code_fifo/uut/rgray[4]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/rgray[3]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/rgray[2]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/rgray[1]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/rgray[0]} {-height 16 -radix unsigned}} /tb_async_gray_code_fifo/uut/rgray
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/wgray_sync
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/we
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/re
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/full
add wave -noupdate -radix unsigned -childformat {{{/tb_async_gray_code_fifo/uut/wgray[4]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/wgray[3]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/wgray[2]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/wgray[1]} -radix unsigned} {{/tb_async_gray_code_fifo/uut/wgray[0]} -radix unsigned}} -subitemconfig {{/tb_async_gray_code_fifo/uut/wgray[4]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/wgray[3]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/wgray[2]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/wgray[1]} {-height 16 -radix unsigned} {/tb_async_gray_code_fifo/uut/wgray[0]} {-height 16 -radix unsigned}} /tb_async_gray_code_fifo/uut/wgray
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rgray_sync
add wave -noupdate -divider wr
add wave -noupdate /tb_async_gray_code_fifo/uut/wptr/clk
add wave -noupdate /tb_async_gray_code_fifo/uut/wptr/rst
add wave -noupdate /tb_async_gray_code_fifo/uut/wptr/incr
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/wptr/gray
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/wptr/binary
add wave -noupdate -divider {New Divider}
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rptr/binary
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rptr/clk
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rptr/rst
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rptr/incr
add wave -noupdate -radix unsigned /tb_async_gray_code_fifo/uut/rptr/gray
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {385000 ps} 0}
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
WaveRestoreZoom {0 ps} {466200 ps}
