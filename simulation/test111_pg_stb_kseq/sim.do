add list -decimal *
radix -symbolic

add wave -position end sim:/top_tb/clk
add wave -position end sim:/top_tb/resetn
add wave -position end sim:/top_tb/u_top/u_c7b/u_core/u_exu/pc_w
add wave -position end sim:/top_tb/u_top/u_c7b/u_core/u_exu/u_lsu/u_stb/v_q
add wave -position end sim:/top_tb/u_top/u_c7b/u_core/u_exu/u_lsu/u_stb/iss_q
add wave -position end sim:/top_tb/u_top/u_c7b/u_core/u_exu/u_lsu/u_stb/biu_wr_req_q
add wave -position end sim:/top_tb/u_top/u_c7b/u_core/u_exu/u_lsu/u_stb/stb_lsu_empty
add wave -position end sim:/top_tb/u_top/cpu_awaddr
add wave -position end sim:/top_tb/u_top/cpu_awvalid
add wave -position end sim:/top_tb/u_top/cpu_awready
add wave -position end sim:/top_tb/u_top/cpu_wdata
add wave -position end sim:/top_tb/u_top/cpu_wvalid
add wave -position end sim:/top_tb/u_top/cpu_wready
add wave -position end sim:/top_tb/u_top/cpu_araddr
add wave -position end sim:/top_tb/u_top/cpu_arvalid
add wave -position end sim:/top_tb/u_top/cpu_arready

run -all
write list test.lst
quit -f
