###############################################################
# This generates an sdf for given corners.
###############################################################
# syn-pt -f prelayout-sdf-gen.tcl | tee mult.sdfgen.log

### This is the script for optimizing the verilog

# Setup control variables:

set power_enable_analysis TRUE
## averaged or time_based
set power_analysis_mode time_based
#set timing_pocvm_enable_analysis TRUE

echo "Previous delay_cal_waveform_analysis_mode $delay_calc_waveform_analysis_mode"
set_app_var delay_calc_waveform_analysis_mode full_design
set_app_var si_enable_analysis true
set_app_var read_parasitics_load_locations true
#set_app_var delay_calc_enhanced_ccsn_waveform_analysis true

############# take out for now...
#set_app_var timing_pocvm_corner_sigma $::env(FP_SIGMA_CORNER)
#set_app_var timing_pocvm_report_sigma $::env(FP_SIGMA_CORNER)
### This seems to be undefined
###set_app_var timiming_pocvm_use_normalized_reporting false

#set RELOAD_SCRIPT "reload-postlayout"

#----------------------------------------------------------------------#
#                        DESIGN DEFINITION                             #
#----------------------------------------------------------------------#


set design_name  mult
set extension    mapped
set synth_dir    "../synthesis/results"
set sim_dir      "../simulation"

set output_load   0.009269
set output_delay  0.178
set clk_period    0.410
set duty_cycle    0.50
set clk_port      "CLK"
set clk_name      "clock"
set clk_phase     [expr $clk_period * $duty_cycle]

set pt_res_dir "results"
file mkdir $pt_res_dir

set fast_corner ff_1p21v_m40c
set slow_corner ss_0p8v_125c

############## technology files #########################
### can include multiple .db files in string.

set driving_cell   "INVX1A12TR"
set load_pin       "A"
set wire_load_mod  "cmos10sf_wl5"

set lib_dir   "/uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/synopsys"

## Artisan 65nm:
set lib_name      "scadv12_cmos10sf_rvt"
set lib_name_fast ${lib_name}_${fast_corner}
set lib_name_slow ${lib_name}_${slow_corner}
set lib_db_fast   ${lib_name_fast}.db
set lib_db_slow   ${lib_name_slow}.db



############# custom library files #############################
#set custom_cells ../lib/custom-cells.v
#set custom_seq   ../lib/custom-sequentials.v



################################################
#            DC configuration variables
# Milkyway related variables
set mw_design_library $design_name.mw
#set mw_power_net   VDD
#set mw_ground_net  VSS
######## ARTISAN 65nm
set mw_logic1_net  VDD
set mw_logic0_net  VSS
set mw_power_port  VDD
set mw_ground_port VSS
######## IBM 180nm
#set mw_logic1_net  VDD!
#set mw_logic0_net  GND!
#set mw_power_port  VDD
#set mw_ground_port GND!
##set mw_tech_file /.../milkyway/tcbn90ghphvt_130a/techfiles/tsmcn90_7lm_6x6.tf
##set mw_reference_library [list /../milkyway/tcbn90ghphvt_130a /../milkyway/tcbn90ghplvt_130a]


# db and cache configuration
set cache_read  {}
set cache_write {}
set allow_newer_db_files       true
set write_compressed_db_files  true
set sh_source_uses_search_path true
#################################################



#----------------------------------------------------------------------#
#                             DESIGN SETUP                             #
#----------------------------------------------------------------------#

set search_path [concat  . $synth_dir $lib_dir $search_path]
set search_path "$search_path ${synopsys_root}/libraries/syn"
set search_path "$search_path ${synopsys_root}/dw/sim_ver"


################################################################

set_message_info -id CMD-041  -limit 2  ;# Defining new tcl variable
set_message_info -id DES-002  -limit 10 ;# Cannot find pin in design
set_message_info -id DBR-020  -limit 10 ;# Renaming of scalar net
set_message_info -id PARA-006 -limit 10 ;# RC annotation for net missing on pin X
set_message_info -id PARA-044 -limit 10 ;# Invalid capacitor no net X, node not found
set_message_info -id PTE-014  -limit 10 ;# No pin to pin timing arc
set_message_info -id RC-203   -limit 3  ;# No CCS model for accurate waveform analysis
set_message_info -id SDF-011  -limit 10 ;# Can't find instance so SDF delay ignored
set_message_info -id SDF-012  -limit 10 ;# Library cell not used in design
set_message_info -id SDF-036  -limit 10 ;# Sum of setup and hold is negative
set_message_info -id UITE-130 -limit 10 ;# Creating clock on internal pin
set_message_info -id UITE-217 -limit 2  ;# forcing pin to be a timing endpoint


set report_default_significant_digits 3


#checkpoint setup

### Set up for fast corner:
# DC library definitions
set local_link_library [list ]
set target_library $lib_db_fast
#set target_library $lib_dir/$lib_db

set synthetic_library "dw_foundation.sldb"
set link_library [concat * $lib_db_fast $synthetic_library]
#set link_library [concat * $lib_dir/$lib_db $synthetic_library]
if [info exists lib_pdb] {
    set physical_library $lib_pdb
} else {
    set physical_library [list ]
}

set symbol_library [list ]



# ------------------------------------------------------------
# Read in Design
# ------------------------------------------------------------
# Read in netlist
read_file -f verilog ${synth_dir}/${design_name}.${extension}.v
# Define top level in the hierarchy
current_design $design_name
# Combine verilog and db files and identify any errors.
link_design

# Read in sdc and sdf files
#read_sdc ${synth_dir}/${design_name}.${extension}.sdc
#read_sdf ${synth_dir}/${design_name}.${extension}.sdf

## Read in ocvm files:
## - not for 65nm

current_design $design_name

### Read in parasitic information
read_parasitics -verbose -increment -format SPEF ${synth_dir}/${design_name}.${extension}.spef

set_operating_conditions -library ${lib_name_fast} -analysis_type single ${fast_corner}

## Information required from sdc file:
set_load $output_load [all_outputs]
set_driving_cell -lib_cell $driving_cell [all_inputs] 
create_clock -name $clk_name -period $clk_period -waveform "0 $clk_phase" [get_port $clk_port]
set_output_delay -clock [get_clocks $clk_name] -max $output_delay [all_outputs]


check_timing
update_timing -full
write_sdf -sig 4 $pt_res_dir/${design_name}.${extension}.${fast_corner}.pt.sdf

# ------------------------------------------------------------
### Now do slow corner:
# ------------------------------------------------------------

# Reset the design:
reset_design
remove_design -all

### Set up for slow corner:
# DC library definitions
set target_library $lib_db_slow
#set target_library $lib_dir/$lib_db

set synthetic_library "dw_foundation.sldb"
set link_library [concat * $lib_db_slow $synthetic_library]
#set link_library [concat * $lib_dir/$lib_db $synthetic_library]


# ------------------------------------------------------------
# Read in Design
# ------------------------------------------------------------
# Read in netlist
read_file -f verilog ${synth_dir}/${design_name}.${extension}.v
# Define top level in the hierarchy
current_design $design_name
# Combine verilog and db files and identify any errors.
link_design

# Read in sdc and sdf files
#read_sdc ${synth_dir}/${design_name}.${extension}.sdc
#read_sdf ${synth_dir}/${design_name}.${extension}.sdf

## Read in ocvm files:
## - not for 65nm

current_design $design_name

### Read in parasitic information
read_parasitics -verbose -increment -format SPEF ${synth_dir}/${design_name}.${extension}.spef

set_operating_conditions -library ${lib_name_slow} -analysis_type single ${slow_corner}

## Information required from sdc file:
set_load $output_load [all_outputs]
set_driving_cell -lib_cell $driving_cell [all_inputs] 
create_clock -name $clk_name -period $clk_period -waveform "0 $clk_phase" [get_port $clk_port]
set_output_delay -clock [get_clocks $clk_name] -max $output_delay [all_outputs]


check_timing
update_timing -full
write_sdf -sig 4 $pt_res_dir/${design_name}.${extension}.${slow_corner}.pt.sdf

exit
