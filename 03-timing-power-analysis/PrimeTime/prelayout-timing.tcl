# syn-pt -f prelayout-timing.tcl | tee pt.timing.log
# or
# source prelayout-timing.tcl inside syn-pp

set power_enable_analysis TRUE
## averaged or time_based
set power_analysis_mode time_based

#----------------------------------------------------------------------#
#                        DESIGN DEFINITION                             #
#----------------------------------------------------------------------#


set design_name  $::env(DESIGN_NAME)
set extension    mapped
set synth_dir    "../synthesis/results"


### EDIT $design_name.cstr.tcl for timing and other constraints!

alias rt report_timing

# Setup global variables:

set delay_calc_waveform_analysis_mode full_design
set_app_var si_enable_analysis true
set_app_var read_parasitics_load_locations true


############## technology files #########################
### can include multiple .db files in string.

### Utah
#set lib_name  "UofU_Digital_v1_2"
#set lib_db    "UofU_Digital_v1_2.db"
#set lib_dir   "/uusoc/facility/cad_common/local/Cadence/lib/UofU_Digital_v1_2/"
### set lib_pdb   physical db defs

## UWashington 130nm:
#set lib_name  "static184cg_1.5V_25C"
#set lib_db    "static184cg_1.5V_25C.db"
#set lib_dir   "/uusoc/facility/cad_common/local/Cadence/lib/cg_lib13_v096/"
##set lib_pdb   physical db defs

## Artisan 130nm:
#set lib_name  "typical"
#set lib_db    "typical.db"
#set lib_dir   "/uusoc/facility/cad_common/IBM/Artisan/8RF-1.2v/aci/sc-x/synopsys/"
#set lib_pdb   "ibm13svt_8lm_2thick_3rf.pdb"

## Artisan 65nm:
set lib_name  "scadv12_cmos10sf_rvt_tt_1p0v_25c"
set lib_db    "scadv12_cmos10sf_rvt_tt_1p0v_25c.db"
set lib_dir   "/uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/synopsys"
#set lib_pdb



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
# DC library definitions
set local_link_library [list ]
set target_library $lib_db
#set target_library $lib_dir/$lib_db

set synthetic_library "dw_foundation.sldb"
set link_library [concat * $lib_db $synthetic_library]
#set link_library [concat * $lib_dir/$lib_db $synthetic_library]
if [info exists lib_pdb] {
    set physical_library $lib_pdb
} else {
    set physical_library [list ]
}

set symbol_library [list ]
################################################################

set_message_info -id UITE-217 -limit 2  ;# forcing pin to be a timing endpoint
set_message_info -id SDF-011  -limit 10 ;# Can't find instance so SDF delay ignored
set_message_info -id SDF-012  -limit 10 ;# Library cell not used in design
set_message_info -id UITE-130 -limit 10 ;# Creating clock on internal pin
set_message_info -id DES-002  -limit 10 ;# Cannot find pin in design
set_message_info -id DBR-020  -limit 10 ;# Renaming of scalar net
set_message_info -id PTE-014  -limit 10 ;# No pin to pin timing arc
set_message_info -id CMD-041  -limit 2  ;# Defining new tcl variable
set_message_info -id SVR-21   -limit 3  ;# tri used with no special attributes
set_message_info -id PWR-303  -limit 5  ;# multi-driver net consolidation

set report_default_significant_digits 3


#checkpoint setup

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
read_sdc ${synth_dir}/${design_name}.${extension}.sdc
read_sdf ${synth_dir}/${design_name}.${extension}.sdf

report_annotated_delay
current_design $design_name

### Read in parasitic information
read_parasitics -increment -format SPEF ${synth_dir}/${design_name}.${extension}.spef

# Add these lines to the end of the script to run timing analysis automatically
update_timing
check_timing

# Report critical paths (worst case paths)
puts "\n\n========== CRITICAL PATHS REPORT ==========\n"
report_timing -path_type full -delay_type max -max_paths 3 > ${design_name}.critical_paths.txt
report_timing -path_type full -delay_type max -max_paths 3

# Input to Register Delays
puts "\n\n========== INPUT TO REGISTER DELAYS ==========\n"
# Try individual input ports since wildcards might be problematic
foreach port [get_ports -filter "direction==in"] {
    puts "\nFrom input port: [get_object_name $port]"
    report_timing -from $port -to [get_pins -hierarchical *D] -max_paths 1
}

# Register to Register Delays
puts "\n\n========== REGISTER TO REGISTER DELAYS ==========\n"
report_timing -from [get_pins -hierarchical *Q] -to [get_pins -hierarchical *D] -max_paths 5 > ${design_name}.reg2reg.txt
report_timing -from [get_pins -hierarchical *Q] -to [get_pins -hierarchical *D] -max_paths 5

# Register to Output Delays
puts "\n\n========== REGISTER TO OUTPUT DELAYS ==========\n"
report_timing -from [get_pins -hierarchical *Q] -to [get_ports -filter "direction==out"] -max_paths 5 > ${design_name}.reg2out.txt
report_timing -from [get_pins -hierarchical *Q] -to [get_ports -filter "direction==out"] -max_paths 5

# Clock Network Delays
puts "\n\n========== CLOCK NETWORK DELAYS ==========\n"
report_timing -from [get_ports CLK] -to [get_pins -hierarchical *CK] -max_paths 5 > ${design_name}.clknet.txt
report_timing -from [get_ports CLK] -to [get_pins -hierarchical *CK] -max_paths 5

# Disable timing report
puts "\n\n========== DISABLED TIMING PATHS ==========\n"
report_disable_timing > ${design_name}.disabled_timing.txt
report_disable_timing

# Timing constraints report
puts "\n\n========== TIMING CONSTRAINTS ==========\n"
report_constraints -all_violators -verbose > ${design_name}.constraints.txt
report_constraints -all_violators -verbose

puts "\n\nTiming analysis complete. Reports written to ${design_name}.*.txt files."

# Exit PrimeTime
exit