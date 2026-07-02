if { ![info exists SCRIPT_PATH] } {
    if { [info exists ::env(SCRIPT_PATH)] } {
	set SCRIPT_PATH $::env(SCRIPT_PATH)
	echo "SCRIPT_Path set to " $SCRIPT_PATH
    } else {
	set SCRIPT_PATH "."
	echo "setting script path to ."
    }
}


## For this, make it fast running, few checks:
#Runtime Exploration (rtm_exp)
set OPTIMIZATION_FLOW  "rtm_exp" ;# Specify one flow out of hplp | hc | rtm_exp

source -echo -verbose ${SCRIPT_PATH}/rm_setup/dc_setup.tcl

#################################################################################
# Design Compiler Reference Methodology Script for Top-Down MCMM Flow
# Script: dc.tcl
# Version: Q-2019.12-SP4  
# Copyright (C) 2007-2020 Synopsys, Inc. All rights reserved.
#################################################################################


#################################################################################
# Additional Variables
#
# Add any additional variables needed for your flow here.
#################################################################################


################################################################################
# You can enable inference of multibit registers from the buses defined in the RTL.
# The replacement of single-bit cells with multibit library cells occurs during execution 
# of the compile_ultra command. This variable has to be set before reading the RTL
#
# set_app_var hdlin_infer_multibit default_all
#################################################################################

if { $OPTIMIZATION_FLOW == "hplp"} {
    set_app_var hdlin_infer_multibit default_all
}

# Enable the support of via resistance for RC estimation to improve the timing 
# correlation with IC Compiler
set_app_var spg_enable_via_resistance_support true

if {[file exists [which ${LIBRARY_DONT_USE_PRE_COMPILE_LIST}]]} {
    puts "RM-Info: Sourcing script file [which ${LIBRARY_DONT_USE_PRE_COMPILE_LIST}]\n"
    source -echo -verbose $LIBRARY_DONT_USE_PRE_COMPILE_LIST
}

#################################################################################
# Setup for Formality Verification
#################################################################################

# In the event of an inconclusive (or hard) verification, we recommend using
# the set_verification_priority commands provided from the analyze_points command
# in Formality. The set_verification_priority commands target specific
# operators to reduce verification complexity while minimizing QoR impact.
# The set_verification_priority commands should be applied after the design
# is read and elaborated.

# For designs that don't have tight QoR constraints and don't have register retiming,
# you can use the following variable to enable the highest productivity single pass flow.
# This flow modifies the optimizations to make verification easier.
# This variable setting should be applied prior to reading in the RTL for the design.

# set_app_var simplified_verification_mode true

# For more information about facilitating formal verification in the flow, refer
# to the following SolvNet article:
# "Resolving Inconclusive and Hard Verifications in Design Compiler"
# https://solvnet.synopsys.com/retrieve/033140.html

# Define the verification setup file for Formality
set_svf ${RESULTS_DIR}/${DCRM_SVF_OUTPUT_FILE}

#################################################################################
# Setup SAIF Name Mapping Database
#
# Include an RTL SAIF for better power optimization and analysis.
#
# saif_map should be issued prior to RTL elaboration to create a name mapping
# database for better annotation.
################################################################################

saif_map -start

#################################################################################
# Read in the RTL Design
#
# Read in the RTL source files or read in the elaborated design (.ddc).
#################################################################################

define_design_lib WORK -path ./WORK

###The following variable helps verification when there are differences between
###DC and FM while inferring logical hierarchies 
#set_app_var hdlin_enable_hier_map true


## k7: Fix topographical mode bug: first run topographical mode, then
if {[file exists [which ${RTL_SOURCE_TOPO_FILE}]]} {
    puts "RM-Info: Loading previously synthesized design file: ${RTL_SOURCE_TOPO_FILE}"
    analyze -format verilog ${RTL_SOURCE_TOPO_FILE}
} else {
    analyze -format verilog ${RTL_SOURCE_FILES}
}
##analyze -format verilog ${RTL_SOURCE_FILES}
elaborate ${DESIGN_NAME}

# OR

# You can read an elaborated design from the same release.
# Using an elaborated design from an older release will not give the best results.

# read_ddc ${DCRM_ELABORATED_DESIGN_DDC_OUTPUT_FILE}
#write -hierarchy -format ddc -output ${RESULTS_DIR}/${DCRM_ELABORATED_DESIGN_DDC_OUTPUT_FILE}


## k7: This is the ending point for rtlopt and starting point for dcopt



#################################################################################
# sets the multibit_mode attribute
#################################################################################
if { $OPTIMIZATION_FLOW == "hplp"} {
    # Enable mapping to multibit only if the timing is not degraded.
    # Adjust the critical Range as required by the design.
    ## ? set_multibit_options -mode timing_driven
    ##set_multibit_options -mode timing_only -critical_range 0.1
    set_multibit_options -mode timing_only
}

#################################################################################
# Reports pre-synthesis congestion analysis.
#################################################################################
if { $OPTIMIZATION_FLOW == "hc"} {
    #Analyze the RTL constructs which may lead to congestion
    analyze_rtl_congestion > ${REPORTS_DIR}/${DCRM_ANALYZE_RTL_CONGESTION_REPORT_FILE}
}

#################################################################################
# Apply Logical Design Constraints
#################################################################################

# For MCMM, do not apply the constraints here.  Constraints should be
# applied for each scenario in the ${DCRM_MCMM_SCENARIOS_SETUP_FILE}

### k7: I load them anyway, currently not set up for MCMM...

puts "RM-Info: Output Load Multiplier value is $OUTPUT_LOAD_MULTIPLIER"
set_driving_cell -lib_cell $DRIVING_CELL -library ${TARGET_LIBRARY_NAME}_${typ_lib} [all_inputs]
set_load [expr $OUTPUT_LOAD_MULTIPLIER * [load_of ${TARGET_LIBRARY_NAME}_${typ_lib}/${DRIVING_CELL}/${LOAD_PIN}]] [all_outputs]

puts "RM-Info: Critical Range value is $CRITICAL_RANGE"
set_critical_range $CRITICAL_RANGE [get_designs *]

## Signal transition time
puts "RM-Info: Maximum Transition value is $MAXIMUM_TRANSITION"
set_max_transition $MAXIMUM_TRANSITION [get_designs *]
#set_max_transition 0.100 [remove_from_collection [all_inputs] [get_port rst]]


### Load specific design constraints

## Fix topographical mode bug:
if {[file exists [which ${CONSTRAINTS_TOPO_FILE}]]} {
    puts "RM-Info: Loading previosly synthesized constraint file: ${CONSTRAINTS_TOPO_FILE}"
    source ${CONSTRAINTS_TOPO_FILE}
}

if {[file exists ${DCRM_CONSTRAINTS_INPUT_FILE}]} {
    puts "RM-Info: Sourcing script file [which ${DCRM_CONSTRAINTS_INPUT_FILE}]\n"
    source -echo -verbose ${DCRM_CONSTRAINTS_INPUT_FILE}
}

### This must execute AFTER rt-constraints.tcl file, for ungroup to work
### NB: Does this create a problem with path finding?
# You can use either SDC file ${DCRM_SDC_INPUT_FILE} or Tcl file 
# ${DCRM_CONSTRAINTS_INPUT_FILE} to constrain your design.
if {[file exists [which ${DCRM_SDC_INPUT_FILE}]]} {
    puts "RM-Info: Reading SDC file [which ${DCRM_SDC_INPUT_FILE}]\n"
    ## read_sdc fails
    ##read_sdc -echo ${DCRM_SDC_INPUT_FILE}
    source -echo -verbose ${DCRM_SDC_INPUT_FILE}
}



## in topo mode, load the pin placement definitions:
if {[shell_is_in_topographical_mode]} {
    #source $PIN_PHYSICAL_CONSTRAINTS_FILE
    echo "Loading pin placement information"
    puts "Warning: *** NOT LOADING PIN PLACEMENT FILE\n"
}

## k7: non-topo mode doesn't understand relative place
#  ## in topo mode, load RP file when justified
#  if {[shell_is_in_topographical_mode]} {
#      echo "In Topographical Mode"
#  } else {
#      ## Definitions loaded in .cstr file...
#      if {[file exists [which ${DC_RELATIVE_PLACE_FILE}]]} {
#      puts "RM-Info: Sourcing RP file ${DC_RELATIVE_PLACE_FILE}\n"
#      source ${DC_RELATIVE_PLACE_FILE}
#      }
#  }


## Uniquify names such that we don't get modelsim clashes:
## k7: unfortunately this messes up relative place...  figure it out!
#set uniquify_naming_style "%s_${DESIGN_NAME}_%d"
#uniquify -force

#check_rp_group -all --- for some reason this seems to fail.


# You can enable analysis and optimization for multiple clocks per register.
# To use this, you must constrain to remove false interactions between mutually exclusive
# clocks.  This is needed to prevent unnecessary analysis that can result in
# a significant runtime increase with this feature enabled.
#
# set_clock_groups -physically_exclusive | -logically_exclusive | -asynchronous \
#                  -group {CLKA, CLKB} -group {CLKC, CLKD} 
#
# set_app_var timing_enable_multiple_clocks_per_reg true


#################################################################################
# Apply The Operating Conditions
#################################################################################

# Set operating condition on top level

# set_operating_conditions -max <max_opcond> -min <min_opcond>

#################################################################################
# Define Operating Voltages on Power Nets
#################################################################################
if {$GATE_POWERP} {
    # Important Note: set_related_supply net settings should now be included in the
    #                 RTL UPF otherwise Formality verification will fail.

    # Create a file with the "set_voltage" commands for your design.

    # Example: set_voltage 1.08 -object_list [list TOP.primary.power LEON3_p0.primary.power]  

    if {[file exists [which ${DCRM_MV_SET_VOLTAGE_INPUT_FILE}]]} {
	puts "RM-Info: Sourcing script file [which ${DCRM_MV_SET_VOLTAGE_INPUT_FILE}]\n"
	source -echo -verbose ${DCRM_MV_SET_VOLTAGE_INPUT_FILE}
    }

    # set_voltage commands will be written out in SDC version 1.8 and might
    # be defined as a part of the SDC for your design.

    # Check and exit if any supply nets are missing a defined voltage.
    if {![check_mv_design -power_nets]} {
	puts "RM-Error: One or more supply nets are missing a defined voltage.  Use the set_voltage command to set the appropriate voltage upon the supply."
	puts "This script will now exit."
	sproc_script_stop
    }
}



#############################################################################
# Power Optimization Setup
#############################################################################

# Include a SAIF file, if possible, for dynamic power scenario.  If a SAIF file
# is not provided, the default switching activity values will be used on input port for propagating
# switching activity.

if {[file exists ${DESIGN_NAME}.saif]} {
    read_saif -auto_map_names -input ${DESIGN_NAME}.saif -instance ${DESIGN_NAME} -verbose
}

# If a SAIF file is not available and a PrimePower mapping file is still
# needed for the design, you can manually update the saif_map database.
## Create a collection of registers in the design

# set power_keep_license_after_power_commands true 
# set track_reg [filter_collection [remove_from_collection [all_registers] [all_macro_cells]] "ff_edge_sense!=0"]; 
#foreach map_reg $track_reg { 
# set RTL_NAME [regsub {_reg} $map_reg {}] 
# saif_map -add_name $RTL_NAME $map_reg 
#}

set power_keep_license_after_power_commands false
#unset track_reg

if {[shell_is_in_topographical_mode]} {
    # For multi-Vth design, replace the following to set the threshold voltage groups in the libraries.

    # set_attribute <my_hvt_lib> default_threshold_voltage_group HVT -type string
    # set_attribute <my_lvt_lib> default_threshold_voltage_group LVT -type string
}

# Starting in J-2014.09, leakage optimization is the default flow and is always enabled.

if {[shell_is_in_topographical_mode]} {
    # Use the following command to enable power prediction using clock tree estimation.

    # set_power_prediction true -ct_references <LIB CELL LIST>
}




#################################################################################
# Check for Design Problems
#################################################################################

# Check the current design for consistency
check_design -summary
check_design > ${REPORTS_DIR}/${DCRM_CHECK_DESIGN_REPORT}



#################################################################################
# Write out Design
#################################################################################

#write -format ddc     -hierarchy -output ${RESULTS_DIR}/${DCRM_FINAL_DDC_OUTPUT_FILE}
write -format verilog -hierarchy -output ${RESULTS_DIR}/${DESIGN_NAME}.rtlopt.v

exit
