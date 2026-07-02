# syn-pt -f prelayout-power.tcl | tee pt.power.log
# or
# source prelayout-power.tcl inside syn-pt

# Setup control variables:

set power_enable_analysis TRUE
## averaged or time_based - using averaged since time_based VCD isn't working
set power_analysis_mode averaged

set_app_var delay_calc_waveform_analysis_mode full_design
set_app_var si_enable_analysis true
set_app_var read_parasitics_load_locations true
#set_app_var delay_calc_enhanced_ccsn_waveform_analysis true


#----------------------------------------------------------------------#
#                        DESIGN DEFINITION                             #
#----------------------------------------------------------------------#


set design_name  mult
set extension    mapped
set synth_dir    "/home/u1538580/Adv_VLSI/Lab_3/synthesis/results"
set sim_dir      "/home/u1538580/Adv_VLSI/Lab_3/simulation"
set vcd_path     "chip_tb/dut/fn"		;# the instance path in design to mult module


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
# Print debug info
puts "Current directory: [pwd]"
puts "Using average-based power analysis instead of VCD-based"

# Read in netlist
read_file -f verilog ${synth_dir}/${design_name}.${extension}.v
# Define top level in the hierarchy
current_design $design_name
# Combine verilog and db files and identify any errors.
link_design
# Read in sdc and sdf files
read_sdc ${synth_dir}/${design_name}.${extension}.sdc
read_sdf ${synth_dir}/${design_name}.${extension}.sdf

### Read in parasitic information
read_parasitics -increment -format SPEF ${synth_dir}/${design_name}.${extension}.spef

report_annotated_delay
current_design $design_name

### Try VCD file reading first
puts "===== VCD File Diagnostics ====="
puts "Checking if VCD file exists:"
if {[file exists ${sim_dir}/${design_name}.vcd]} {
    puts "VCD file exists at: ${sim_dir}/${design_name}.vcd"
    puts "File size: [file size ${sim_dir}/${design_name}.vcd] bytes"
    
    # Try to read a few lines from the VCD file to see its structure
    if {[catch {set vcdf [open ${sim_dir}/${design_name}.vcd r]} err]} {
        puts "Error opening VCD file: $err"
    } else {
        puts "First 20 lines of VCD file:"
        for {set i 0} {$i < 20} {incr i} {
            gets $vcdf line
            if {[eof $vcdf]} break
            puts "  $line"
        }
        close $vcdf
    }
} else {
    puts "ERROR: VCD file does not exist at ${sim_dir}/${design_name}.vcd"
}
puts "=============================="

# Try to read the VCD file with the corrected path
puts "Trying to read VCD file with path: ${vcd_path}"
if {[catch {read_vcd ${sim_dir}/${design_name}.vcd -strip_path ${vcd_path}} result]} {
    puts "Error reading VCD file: $result"
    puts "Using estimated activity values for power analysis"
} else {
    puts "Successfully read VCD file with path: ${vcd_path}"
}

# Set default switching activity for the design - using global approach
puts "Setting default switching activity values"

# Set activity for global types - these commands work well
set_switching_activity -static_probability 0.5 -toggle_rate 0.1 -period 10 -type inputs
set_switching_activity -static_probability 0.5 -toggle_rate 0.05 -period 10 -type outputs
set_switching_activity -static_probability 0.5 -toggle_rate 0.2 -period 10 -type registers

### Report timing for the design:
update_timing
check_timing
report_timing           >  timing_report.pt.preroute.txt
report_disable_timing   >> timing_report.pt.preroute.txt
report_constraints -all_violators -verbose >> report_constraints.pt.preroute.txt

# Generate power reports
puts "Generating power reports"
update_power
check_power  >  ${design_name}.pt.power
report_power >> ${design_name}.pt.power

puts "Power analysis complete"
puts "See ${design_name}.pt.power for results"

exit