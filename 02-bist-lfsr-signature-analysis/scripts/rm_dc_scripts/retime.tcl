### Retime the design!
### Required Variables:
# RETIME_AMT        : Integer number of pipeline stages to be retimed
# RETIMED_SUBMODULE : Name of the design module to be retimed (usually $DESIGN_NAME)
# RETIME_OUTPUT_REG : Output register (not retimed)

# Allow the first synthesis to optimize for total retimed path latency
set_multicycle_path $env(RETIME_AMT) -from [all_inputs] -to [all_registers -data_pins]

## First run a compile to get minimal area of the design
compile -area_effort high
#compile_ultra
optimize_netlist -area

# Now remove the multicycle_path constraints
reset_path -to [all_registers -data_pins]

### Set retime options:
#set_app_var simplified_verification_mode_allow_retiming true
## allow retiming across registers with different delay targets
set_app_var compile_retime_exception_registers true

## Ensure that logic isn't pushed to the output
echo "set_dont_retime [get_object_name [get_cells -hier $env(RETIME_OUTPUT_REG)]]"
set_dont_retime [get_cells -hier $env(RETIME_OUTPUT_REG)]

## First pass optimization:
optimize_registers -justification_effort high
## Turn on retiming optimizations in compile_ultra
set_optimize_registers -design $env(RETIMED_SUBMODULE) true
set_balance_registers true

## Now proceed to traditional synthesis (with retiming variables set)



############################################
## To evaluate results in primetime:
#set_max_delay [expr $env(CLOCK_PERIOD) - 150] -from [all_inputs] -to [all_registers -data_pins]
#set_max_delay [expr $env(CLOCK_PERIOD) - 50] -from [all_registers -clock_pins] -to [all_registers -data_pins]
#set_max_delay 50 -from [all_registers -clock_pins] -to [all_outputs]

## Some additional arguments to consider:
## set_optimize_registers true -design $env(RETIMED_SUBMODULE)
## optimize_registers -check_design -print_critical_loop -verbose -only_attributed_designs
# Reset constraints to allow retiming to all registers -- not needed now.
#reset_path -to [get_object_name [all_outputs]]
#reset_path -to [get_object_name [all_registers -data_pins]]
