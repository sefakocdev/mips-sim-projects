transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/and_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/or_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/xor_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/nor_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/cla_adder_4bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/cla_adder_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/cla_sub_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/less_than_32bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/alu.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/mux_2x1.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/mux32_2x1.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/mux32_8x1.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/mips.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/control_unit.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/alu_control.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/sign_extend.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/shift_left_2.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/memory_block.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/instruction_block.v}
vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/register_block.v}

vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/new/SefaKOC_ALU/modules/mips_testbench.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  mips_testbench

add wave *
view structure
view signals
run -all
