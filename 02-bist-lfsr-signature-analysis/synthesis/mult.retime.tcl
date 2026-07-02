### Retime the design!
### Required Variables:
# RETIME_AMT        : Integer number of pipeline stages to be retimed
# RETIMED_SUBMODULE : Name of the design module to be retimed (usually $DESIGN_NAME)
# RETIME_OUTPUT_REG : Output register (not retimed) - don't define if not used

# Allow the first synthesis to optimize for total retimed path latency
set_multicycle_path $env(RETIME_AMT) -from [all_inputs] -to [all_registers -data_pins]

## First run a compile to get minimal area of the design
compile -area_effort high -no_design_rule
#compile_ultra
optimize_netlist -area

# Now remove the multicycle_path constraints
reset_path -to [all_registers -data_pins]

### Set retime options:
#set_app_var simplified_verification_mode_allow_retiming true
## allow retiming across registers with different delay targets
set_app_var compile_retime_exception_registers true

## Ensure that logic isn't pushed to the output
if { [info exists ::env(RETIME_OUTPUT_REG)] } {
    echo "set_dont_retime [get_object_name [get_cells -hier $env(RETIME_OUTPUT_REG)]]"
    set_dont_retime [get_cells -hier $env(RETIME_OUTPUT_REG)]
}

## First pass optimization:
optimize_registers -justification_effort high
## Turn on retiming optimizations in compile_ultra
set_optimize_registers -design $env(RETIMED_SUBMODULE) true
set_balance_registers true

## Now proceed to traditional synthesis (with retiming variables set)

