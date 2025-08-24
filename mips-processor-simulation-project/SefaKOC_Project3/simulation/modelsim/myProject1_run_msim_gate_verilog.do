transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {myProject1.vo}

vlog -vlog01compat -work work +incdir+C:/Users/kocse/Desktop/SefaKOC_1901042663_HW2/SefaKOC_ALU/modules {C:/Users/kocse/Desktop/SefaKOC_1901042663_HW2/SefaKOC_ALU/modules/mips_testbench.v}

vsim -t 1ps -L altera_ver -L altera_lnsim_ver -L cyclonev_ver -L lpm_ver -L sgate_ver -L cyclonev_hssi_ver -L altera_mf_ver -L cyclonev_pcie_hip_ver -L gate_work -L work -voptargs="+acc"  mips_testbench

add wave *
view structure
view signals
run -all
