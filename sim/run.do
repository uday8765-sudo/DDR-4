# ==============================================================================
#  Questasim / Modelsim Run Script for DDR4 Memory Verification Environment
# ==============================================================================

# Close existing active simulation windows safely
quit -sim
.main clear

# Create a clean working library directory
if [file exists work] {
    vdel -all -lib work
}
vlib work
vmap work work

# FIX: Added "+incdir+." to tell Questasim to look into the current directory for `include files
vlog -sv +acc +incdir+. ddr4_top.sv [cite: 240]

# Initialize simulation on the top module
vsim -voptargs="+acc" \
     -t 1ps \
     -sv_lib [string map {\\ /} "$::env(MODEL_TECH)/uvm_dpi"] \
     +UVM_TESTNAME=ddr4_write_read_test \
     +UVM_VERBOSITY=UVM_HIGH \
     work.ddr4_top

# Log all design unit signals throughout simulation phases
log -r /*

# Run the simulation sequence until phase objections drop
run -all

# Zoom out waveform viewer automatically
wave zoom full
