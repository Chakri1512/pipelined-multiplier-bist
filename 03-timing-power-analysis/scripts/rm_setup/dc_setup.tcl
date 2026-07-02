### Include path references

source -echo -verbose ${SCRIPT_PATH}/rm_setup/common_setup.tcl
source -echo -verbose ${SCRIPT_PATH}/rm_setup/dc_setup_filenames.tcl

puts "RM-Info: Running script [info script]\n"


#set variable OPTIMIZATION_FLOW from following RM+ flows
#High Performance Low Power (hplp)
#High Connectivity (hc)
#Runtime Exploration (rtm_exp)
#set OPTIMIZATION_FLOW  "hplp" ;# Specify one flow out of hplp | hc | rtm_exp

### Determine the optimizations to use in Design Compiler:
if { ![info exists OPTIMIZATION_FLOW] } {
    if { [info exists ::env(OPTIMIZATION_FLOW)] } {
	set OPTIMIZATION_FLOW $::env(OPTIMIZATION_FLOW)
	echo "OPTIMIZATION_FLOW set to " $OPTIMIZATION_FLOW
    } else {
	echo "setting optimization flow to default hplp (high performance low power)"
	set OPTIMIZATION_FLOW "hplp"
    }
}



#################################################################################
# Design Compiler Reference Methodology Setup for Top-Down MCMM Flow
# Script: dc_setup.tcl
# Version: Q-2019.12-SP4 
# Copyright (C) 2007-2020 Synopsys, Inc. All rights reserved.
#################################################################################


#################################################################################
# Setup Variables
#
# Modify settings in this section to customize your Design Compiler Reference 
# Methodology run.
# Portions of dc_setup.tcl may be used by other tools so program name checks
# are performed where necessary.
#################################################################################

  # The following setting removes new variable info messages from the end of the log file
  set_app_var sh_new_variable_message false

if {$synopsys_program_name == "dc_shell" || $synopsys_program_name == "de_shell" || $synopsys_program_name == "dcnxt_shell"}  {

    #################################################################################
    # Design Compiler and  DC Explorer Setup Variables
    #################################################################################

    # Use the set_host_options command to enable multicore optimization to improve runtime.
    # This feature has special usage and license requirements.  Refer to the 
    # "Support for Multicore Technology" section in the Design Compiler User Guide
    # for multicore usage guidelines.
    # Note: This is a DC Ultra feature and is not supported in DC Expert.

    set_host_options -max_cores 4

    if {[shell_is_dcnxt_shell]} {
	set_host_options -max_cores 8
    }


    # Change alib_library_analysis_path to point to a central cache of analyzed libraries
    # to save runtime and disk space.  The following setting only reflects the
    # default value and should be changed to a central location for best results.

    set_app_var alib_library_analysis_path .

    # Add any additional Design Compiler variables needed here

    #################################################################################
    # DC Explorer Specific Setup Variables
    #################################################################################

    if {[shell_is_in_exploration_mode]} {
	# Uncomment the following setting to use top-level signal ports instead of a  
	# isolation power controller.

	# set_app_var upf_auto_iso_enable_source top_level_port
 
	# Uncomment the following setting to allow DC Explorer to perform optimization with
	# physical design data and ensure all scenarios for Multicorner-Multimode (MCMM) are 
	# considered during synthesis.
 
	set_app_var de_enable_physical_flow true 

	# Add any additional DC Explorer variables needed here

    }
}


### Identify the files to synthesize from RTL_SOURCE_FILES or DESIGN_NAME
if { ![info exists RTL_SOURCE_FILES] } {
    if { [info exists ::env(RTL_SOURCE_FILES)] } {
	set RTL_SOURCE_FILES $::env(RTL_SOURCE_FILES)
	echo "RTL_SOURCE_FILES set to " $RTL_SOURCE_FILES
    } else {
	if { ![info exists DESIGN_NAME] } {
	    set DESIGN_NAME $::env(DESIGN_NAME)
	}
	echo "setting rtl source files to ${DESIGN_NAME}.v"
	set RTL_SOURCE_FILES "${DESIGN_NAME}.v"
    }
}


# The location of the pins: k7:
set PIN_PHYSICAL_CONSTRAINTS_FILE "${DESIGN_NAME}.pin_pad_constraints.tcl"	;


# The following variables are used by scripts in the rm_dc_scripts folder to direct 
# the location of the output files.

set REPORTS_DIR "reports"
set RESULTS_DIR "results"

file mkdir ${REPORTS_DIR}
file mkdir ${RESULTS_DIR}

## Set the varible to TRUE if ICC2 LINK is being used in the flow. { TRUE FALSE }
set ICC2LINK_FLOW "FALSE" 

## Set the varible to TRUE to enable NDM Flow in DCNXT. { TRUE FALSE }
set NDM_FLOW "FALSE"



### NB:k7: I think these are extensions to the RM flow
### Bug fix for topographical mode: Define these three files.
### -topo mode doesn't do min_delay, so create delays by running non-topo
### mode, then manually create this file, and then run -topo mode.
set IN_SIZEONLY_FILE        "" ;# "${DESIGN_NAME}.sizeonly.tcl" ;#
set RTL_SOURCE_TOPO_FILE    "" ;# $DCRM_FINAL_VERILOG_OUTPUT_FILE ;# When fixing topo bug
set CONSTRAINTS_TOPO_FILE   "" ;# $DCRM_FINAL_SDC_OUTPUT_FILE ;#
set DC_RELATIVE_PLACE_FILE  "" ;#
###set IN_SIZEONLY_FILE        ${DESIGN_NAME}.sizeonly.tcl ;#
###set RTL_SOURCE_TOPO_FILE    ${RESULTS_DIR}/${DCRM_FINAL_VERILOG_OUTPUT_FILE} ;# When fixing topo bug
###set CONSTRAINTS_TOPO_FILE   ${RESULTS_DIR}/${DCRM_FINAL_SDC_OUTPUT_FILE} ;#
###set DC_RELATIVE_PLACE_FILE  ${DESIGN_NAME}.relativeplace.tcl


#################################################################################
# Search Path Setup
#
# Set up the search path to find the libraries and design files.
#################################################################################

## Add DC specific milkyway search path for topographical mode...
#set_app_var search_path ". $synthesis_path $synthesis_path/${DESIGN_NAME}_LIB/CEL ${ADDITIONAL_SEARCH_PATH} $search_path"

set_app_var search_path ". ${ADDITIONAL_SEARCH_PATH} $search_path"

#################################################################################
# Library Setup
#
# This section is designed to work with the settings from common_setup.tcl
# without any additional modification.
#################################################################################

# Milkyway variable settings

# Make sure to define the Milkyway library variable
# mw_design_library, it is needed by write_milkyway command

set mw_reference_library ${MW_REFERENCE_LIB_DIRS}
set ndm_reference_library ${NDM_REFERENCE_LIB_DIRS}
set mw_design_library ${DCRM_MW_LIBRARY_NAME}
set ndm_design_library ${DCRM_NDM_LIBRARY_NAME}

set mw_site_name_mapping { {CORE unit} {Core unit} {core unit} }

# The remainder of the setup below should only be performed in Design Compiler or DC Explorer
if {$synopsys_program_name == "dc_shell" || $synopsys_program_name == "de_shell" || $synopsys_program_name == "dcnxt_shell"}  {

    set_app_var target_library ${TARGET_LIBRARY_FILES}
    set_app_var synthetic_library dw_foundation.sldb

    set_app_var link_library "* $target_library $ADDITIONAL_LINK_LIB_FILES $synthetic_library"

    echo "TARGET LIBRARIES: ${TARGET_LIBRARY_FILES}"
    echo "MIN LIBRARIES: ${MIN_LIBRARY_FILES}"

    # To apply the same min library to all scenarios for Multicorner-Multimode (MCMM), 
    # uncomment the following to use set_min_library here.  Otherwise specify the min library
    # with set_operating_conditions for each scenario in the ${DCRM_MCMM_SCENARIOS_SETUP_FILE}.
    # Set min libraries if they exist
    foreach {max_library min_library} $MIN_LIBRARY_FILES {
	echo "set_min_library $max_library -min_version $min_library"
	set_min_library $max_library -min_version $min_library
    }

    if {[shell_is_in_topographical_mode]} {

	if {$NDM_FLOW == TRUE} {
	    if {[shell_is_dcnxt_shell]} {   
		create_lib -technology ${TECH_FILE} -ref_libs $ndm_reference_library $ndm_design_library
	    }
	## \} I think this is a mistake, I removed this.
	} else {

	# To activate the extended layer mode to support 4095 layers
	# uncomment the extend_mw_layers command before creating the
	# Milkyway library. The extended layer mode is permanent and
	# cannot be reverted back to the 255 layer mode once activated.

	extend_mw_layers

	# Only create new Milkyway design library if it doesn't already exist
	if {![file isdirectory $mw_design_library ]} {
	    create_mw_lib -technology $TECH_FILE \
		-mw_reference_library $mw_reference_library \
		$mw_design_library
	} else {
	    # If Milkyway design library already exists, ensure that it is consistent
	    # with specified Milkyway reference libraries
	    set_mw_lib_reference $mw_design_library -mw_reference_library $mw_reference_library
	}

	open_mw_lib     $mw_design_library

	set_check_library_options -mcmm
	check_library > ${REPORTS_DIR}/${DCRM_CHECK_LIBRARY_REPORT}

	## NB:k7: Get TLUPLUS working...
	#set_tlu_plus_files -max_tluplus $TLUPLUS_MAX_FILE \
	#    -min_tluplus $TLUPLUS_MIN_FILE \
	#    -tech2itf_map $MAP_FILE
	#check_tlu_plus_files

	# For MCMM flow, do not set_tlu_plus_files here.  TLUPlus files should be
	# set up for each scenario in the ${DCRM_MCMM_SCENARIOS_SETUP_FILE}
    }
    }


    #################################################################################
    # Library Modifications
    #
    # Apply library modifications after the libraries are loaded.
    #################################################################################

    if {[file exists [which ${LIBRARY_DONT_USE_FILE}]]} {
	puts "RM-Info: Sourcing script file [which ${LIBRARY_DONT_USE_FILE}]\n"
	source -echo -verbose ${LIBRARY_DONT_USE_FILE}
    } else {
	puts "RM-Info: -D- Did not find file ${LIBRARY_DONT_USE_FILE}]\n"
    }

    # Tcl file for Synopsys Logic Library don't use list before first compile          
    # Redefined
    #set LIBRARY_DONT_USE_PRE_COMPILE_LIST  "./rm_dc_scripts/snpsll_hpdu_synth.tcl"
}

#################################################################################
### k7: Suppress error messages that we don't want to see
### LINT-28: unconnected ports
### LINT-29: feedthroughs
### LINT-31: shorted outputs
### LINT-52: constant outputs
if [info exists dc_shell_mode] {
    set_message_info -id CMD-036   -limit 10 ;# value for object list must have 1 element 
    set_message_info -id DDB-72    -limit 10 ;# added DesignWare key list to module
    set_message_info -id HDL-193   -limit 25 ;# Contact is missing an attribute
    set_message_info -id LBR-1     -limit 5  ;# Cannot find the design
    set_message_info -id OPT-164   -limit 7  ;# Multi-driven net pin excluded from MPN fixing
    set_message_info -id OPT-170   -limit 2  ;# Changing wire load model
    set_message_info -id OPT-319   -limit 2  ;# Complementing port
    set_message_info -id OPT-776   -limit 10 ;# Ungrouping hierarchy before pass 1
    set_message_info -id OPT-1726  -limit 1  ;# Variable only suppored in DC NXT
    set_message_info -id PSYN-024  -limit 5  ;# Library cell without physical cell description
    set_message_info -id PSYN-025  -limit 5  ;# Physical cell without logical cell description
    set_message_info -id PSYN-039  -limit 5  ;# Cell being marked as dont_use
    set_message_info -id PSYN-040  -limit 5  ;# Cell marked as dont_touch due to fixed placement
    set_message_info -id PSYN-053  -limit 10 ;# Relative Placement block size estimate
    set_message_info -id PSYN-058  -limit 5  ;# No physical link for logical cell lib
    set_message_info -id PSYN-1002 -limit 2  ;# Skipping high fanout net marked dont_touch
    set_message_info -id PWR-80    -limit 1  ;# There is no defined clock in the design
    set_message_info -id PWR-703   -limit 3  ;# Performing clock-gating on design
    set_message_info -id PWR-730   -limit 3  ;# Performing clock gating on design
    set_message_info -id PWR-806   -limit 3  ;# Skipping clock-gating on design
    set_message_info -id PWR-891   -limit 1  ;# Low power placement not performed
    set_message_info -id TIM-112   -limit 10 ;# Input delay added to clock's propagated skew
    set_message_info -id TIM-113   -limit 10 ;# Delay values added to clock's propagated skew
    set_message_info -id TIM-175   -limit 2  ;# break timing path due to user constraint
    set_message_info -id UID-4     -limit 5  ;# Design is not defined
    set_message_info -id UID-95    -limit 5  ;# Can't find RP groups
    set_message_info -id UID-109   -limit 10 ;# Can't find cell
    set_message_info -id UID-193   -limit 2  ;# Set size_only for all instances of cell
    set_message_info -id UID-341   -limit 5  ;# Desing has unresolved references
    set_message_info -id UID-401   -limit 2  ;# Driving cell design attribute added

}


set report_default_significant_digits 3

puts "RM-Info: Completed script [info script]\n"

