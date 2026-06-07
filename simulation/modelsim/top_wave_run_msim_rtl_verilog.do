transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/triangle_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/top_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/square_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/sine_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/sawtooth_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/piso_converter.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/noise_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/mulin_oneout.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/i2c_master.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/i2c_config.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/Hex_display.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/ecg_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/clk_div.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/amp_mode.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/LAB_v1_DE10/add_signal.v}

