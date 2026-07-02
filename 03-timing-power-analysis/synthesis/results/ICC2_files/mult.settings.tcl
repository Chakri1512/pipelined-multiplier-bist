
##################################################################
# Created by :	Design Compiler
# Version    :	S-2021.06-SP5 Jan 11, 2022
# Date       :	Sat May 10 16:54:07 2025
# Command    :	write_icc2_files -environment_only	\
#		-o results/ICC2_files/mult.settings.tcl 
##################################################################

##################################################################
# Set application variables for app 
##################################################################
set_app_var search_path "$search_path .                                        \
/uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/synopsys            \
./synthesis/results .                                                          \
/uusoc/facility/cad_common/Synopsys/SYN-S22/libraries/syn                      \
/uusoc/facility/cad_common/Synopsys/SYN-S22/dw/syn_ver                         \
/uusoc/facility/cad_common/Synopsys/SYN-S22/dw/sim_ver "

##################################################################
# Set application variables for design 
##################################################################
set_app_options -name design.bus_delimiters -value {[]}

##################################################################
# Set application variables for mv 
##################################################################
set_app_options -name mv.cells.no_main_power_violations -value true 

##################################################################
# Set application variables for power 
##################################################################
set_app_options -name power.default_static_probability -value 0.5 
set_app_options -name power.default_toggle_rate -value 0.1 
set_app_options -name power.default_toggle_rate_reference_clock -value fastest
set_app_options -name mv.upf.enable_golden_upf -value false 

##################################################################
# Set application variables for time 
##################################################################
set_app_options -name time.enable_clock_to_data_analysis -value false 
set_app_options -name time.high_fanout_net_pin_capacitance -value 1pF
set_app_options -name time.high_fanout_net_threshold -value 1000 
set_app_options -name time.use_special_default_path_groups -value false 
set_app_options -name time.remove_clock_reconvergence_pessimism -value false 
set_app_options -name time.gclock_source_network_num_master_registers -value   \
10000000 
set_app_options -name time.disable_cond_default_arcs -value false 
set_app_options -name time.crpr_remove_clock_to_data_crp -value false 
set_app_options -name time.clock_reconvergence_pessimism -value normal 
set_app_options -name time.case_analysis_sequential_propagation -value never 

##################################################################
# Set attributes 
##################################################################

##################################################################
# Commands 
##################################################################

current_design mult

set_dont_touch_network [get_ports CLK]
##################################################################
