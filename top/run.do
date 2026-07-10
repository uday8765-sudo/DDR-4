# ==============================================================================
#  Questasim / Modelsim Run Script for DDR4 Memory Verification Environment
# ==============================================================================

# Close existing active simulation windows safely
quit -sim


if [file exists work] {
    vdel -all -lib work
}
vlib work
vmap work work

vlog -sv +acc ddr4_top.sv

vsim -voptargs="+acc" \
     -t 1ps \
     -sv_lib [string map {\\ /} "$::env(MODEL_TECH)/uvm_dpi"] \
     +UVM_TESTNAME=ddr4_write_read_test \
     +UVM_VERBOSITY=UVM_HIGH \
     work.ddr4_top

log -r /*


