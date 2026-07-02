puts "RM-Info: Running script [info script]\n"

##########################################################################################
# Variables common to all reference methodology scripts
# Script: common_setup.tcl
# Version: Q-2019.12-SP4 
# Copyright (C) 2007-2020 Synopsys, Inc. All rights reserved.
##########################################################################################

### Take the following from environment variables, if defined
### Otherwise use the defaults here:
### 
### DESIGN_NAME       <top-cell-name>
### LAYOUT_DENSITY    0.80
### ASPECT_RATIO      2.00
### FP_WIDTH and FP_HEIGHT (if defined, use W,H not aspect ratio)


# Define IO to core spacing for power rings
# Spacing for power and ground ring around design
# Should be multiple of 2.4 for current library


####################################################################
# Begin Design Definition and Mode Setup

# Define top level cell.
# To make generic, create DESIGN_NAME environmental variable
if { ![info exists DESIGN_NAME] } {
    if { [info exists ::env(DESIGN_NAME)] } {
	set DESIGN_NAME $::env(DESIGN_NAME)
	echo "Design set to $DESIGN_NAME"
    } else {
	set DESIGN_NAME "design"
	echo "Warning: setting design name to default of $DESIGN_NAME"
    }
}

# Define layout density
# To make generic, create LAYOUT_DENSITY environmental variable
if { ![info exists LAYOUT_DENSITY] } {
    if { [info exists ::env(LAYOUT_DENSITY)] } {
	set LAYOUT_DENSITY $::env(LAYOUT_DENSITY)
	echo "Design density set to $LAYOUT_DENSITY"
    } else {
	set LAYOUT_DENSITY 0.80
	echo "Information: setting layout density to default of $LAYOUT_DENSITY"
    }
}


# Define aspect ratio
# To make generic, create ASPECT_RATIO environmental variable
if { ![info exists ASPECT_RATIO] } {
    if { [info exists ::env(ASPECT_RATIO)] } {
	set ASPECT_RATIO $::env(ASPECT_RATIO)
	echo "Design Aspect Ratio set to $ASPECT_RATIO"
    } else {
	set ASPECT_RATIO 1.00
	echo "Information: setting aspect ratio to default of $ASPECT_RATIO"
    }
}

# To use width and heigh rather than aspect ratio, define these env vars
if { [info exists ::env(FP_WIDTH)] } {
    puts "Information: Defining floorplan by width and height"
    puts "Design Width = $::env(FP_WIDTH), height = $::env(FP_HEIGHT)"
    set FP_WIDTH $::env(FP_WIDTH)
    set FP_HEIGHT $::env(FP_HEIGHT)
}


if { ![info exists CRITICAL_RANGE] } {
    if { [info exists ::env(CRITICAL_RANGE)] } {
	set CRITICAL_RANGE $::env(CRITICAL_RANGE)
	echo "Critical Range set to $CRITICAL_RANGE"
    } else {
	set CRITICAL_RANGE 0.100
	echo "Information: setting critical range to default of $CRITICAL_RANGE"
    }
}


if { ![info exists MAXIMUM_TRANSITION] } {
    if { [info exists ::env(MAXIMUM_TRANSITION)] } {
	set MAXIMUM_TRANSITION $::env(MAXIMUM_TRANSITION)
	echo "Maximum transition set to $MAXIMUM_TRANSITION"
    } else {
	set MAXIMUM_TRANSITION 0.180
	echo "Information: setting maximum transition to default of $MAXIMUM_TRANSITION"
    }
}


if { ![info exists OUTPUT_LOAD_MULTIPLIER] } {
    if { [info exists ::env(OUTPUT_LOAD_MULTIPLIER)] } {
	set OUTPUT_LOAD_MULTIPLIER $::env(OUTPUT_LOAD_MULTIPLIER)
	echo "OUTPUT_LOAD_MULTIPLIER set to $OUTPUT_LOAD_MULTIPLIER"
    } else {
	set OUTPUT_LOAD_MULTIPLIER 5
	echo "Information: setting OUTPUT_LOAD_MULTIPLIER to default of $OUTPUT_LOAD_MULTIPLIER"
    }
}



##################################################################
### Set up the operating modes either from Makefile or Environment

if { ![info exists GATE_CLOCKP] } {
    if { [info exists ::env(GATE_CLOCKP)] } {
	set GATE_CLOCKP $::env(GATE_CLOCKP)
	echo "Clock gating mode set to " $GATE_CLOCKP
    } else {
	set GATE_CLOCKP "false"
	echo "Setting clock gating mode to false"
    }
}

if { ![info exists GATE_POWERP] } {
    if { [info exists ::env(GATE_POWERP)] } {
	set GATE_POWERP $::env(GATE_POWERP)
	echo "Power gating mode set to " $GATE_POWERP
    } else {
	set GATE_POWERP "false"
	echo "Setting power gating mode to false"
    }
}

if { ![info exists SCAN_TESTP] } {
    if { [info exists ::env(SCAN_TESTP)] } {
	set SCAN_TESTP $::env(SCAN_TESTP)
	echo "Scan test mode set to " $SCAN_TESTP
    } else {
	set SCAN_TESTP "false"
	echo "Setting scan test mode to false"
    }
}


if { ![info exists RETIMEP] } {
    if { [info exists ::env(RETIMEP)] } {
	set RETIMEP $::env(RETIMEP)
	echo "Retiming optimizations set to " $RETIMEP
    } else {
	set RETIMEP "false"
	echo "Setting retiming optimizations to false"
    }
}


# End Design Definition and Mode Setup
####################################################################


##set DESIGN_REF_DATA_PATH          ""  ;#  Absolute path prefix variable for library/design data.
                                       #  Use this variable to prefix the common absolute path  
                                       #  to the common variables defined below.
                                       #  Absolute paths are mandatory for hierarchical 
                                       #  reference methodology flow.



#######################################################################################
############################## GF cmos65g Library #####################################
#######################################################################################

set typ_lib         "tt_1p0v_25c"
set max_lib         "ss_0p9v_125c"
set min_lib         "ff_1p1v_m40c"

set tech_path       "/uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12"

set cell_density    "scadv12"
set cell_height     "a12"
set base_name	    "cmos10sf"
set lib_thresh0     "rvt"
set lib_thresh1	    "hvt"
set lib_thresh2	    "lvt"

## Nodes without operating condition:
set node_name0       "${cell_density}_${base_name}_${lib_thresh0}"
set node_name1       "${cell_density}_${base_name}_${lib_thresh1}"
set node_name2       "${cell_density}_${base_name}_${lib_thresh2}"

############# Wire models incomplete:
set wire_load_model "cmos10sf_wl10"
set wire_model_syn "5_20_02_ut20"
### nb: need TLU files!
set tlu_path       ""
set tlu_map_path   ""
########### END wire models

set lib_path0      "${tech_path}/synopsys"

# k7: make sure set_wire_load_selection_group is used rather than wire_load_model
set WIRE_LOAD_MODEL              ${wire_load_model}	;# Use wire load model if not in topographical mode
set DRIVING_CELL                 "INVX1A12TR"
set LOAD_PIN                     "A"		;# pin for output load (4x of driving cell)
set OPERATING_CONDITION          "$typ_lib"	;# operating conditions


#######################################################################################
############################### LIB ACCESS USAGE ######################################
#######################################################################################

########## Libs used in the design ##########
## set LIBRARY_DONT_USE_SYN_* files to force specific gate usage.
## Probably very important for hvt devices 

set cell_paths "${lib_path0}"
set lib_names "${node_name0}"
#set lib_names "${node_name0} ${node_name1} ${node_name2}"


################
## Generic paths
## Structure design to synthesize in subdirectory:
set synthesis_path  "./synthesis" ;


## k7: Wire load, input load, output load definition


#  Milkyway technology file (used by DC, DCNXT)
set TECH_FILE             "${tech_path}/astro/tf/${base_name}_${cell_height}_${wire_model_syn}.tf"

# NDM Reference Library (used by DCNXT)
set NDM_REFERENCE_LIB_DIRS        "" 

# Mapping file for TLUplus  (used by DC, DCNXT)
##set MAP_FILE              "${tlu_map_path}/starrc_2xa1xd3xe2z_1.0a.map"
set MAP_FILE              ""

# Max TLUplus file  (used by DC, DCNXT)
##set TLUPLUS_MAX_FILE      "${tlu_path}/typical_CCworst/cln12ffc_1p9m_2xa1xd3xe2z_mim_ut-alrdl_typical_CCworst.tluplus"  ;#  Max TLUplus file
set TLUPLUS_MAX_FILE              ""  ;

##set TLUPLUS_FILE          "${tlu_path}/typical/cln12ffc_1p9m_2xa1xd3xe2z_mim_ut-alrdl_typical.tluplus"

# Min TLUplus file  (used by DC, DCNXT)
##set TLUPLUS_MIN_FILE      "${tlu_path}/typical_CCbest/cln12ffc_1p9m_2xa1xd3xe2z_mim_ut-alrdl_typical_CCbest.tluplus"  ;#  Min TLUplus file
set TLUPLUS_MIN_FILE              ""  ;


#### NB: k7: MISSING MODELS RIGHT NOW...
### Leave FA, FB, and LB for over the cell signal, power, and ground routing
set MIN_ROUTING_LAYER            "M1"   ;# Min routing layer (used by DC, DCNXT)
set MAX_ROUTING_LAYER            "M5"   ;# Max routing layer (used by DC, DCNXT)

set TARGET_LIBRARY_NAME	 "${node_name0}"	;# lib
#set TARGET_LIBRARY_NAME2 "${node_name1}"	;# lib
echo $TARGET_LIBRARY_NAME

# Tcl file with library modifications for dont_use
set LIBRARY_DONT_USE_FILE        "${SCRIPT_PATH}/data/dont-use-sim.tcl"


## TIEHI and TIELO cells: (not used)
#set TIEHI_CELL_NAME      "TIEHIX1A12TR"
#set TIELO_CELL_NAME      "TIELOX1A12TR"



##########################################################################################
# Hierarchical Flow Design Variables
##########################################################################################

set HIERARCHICAL_DESIGNS           "$DESIGN_NAME" ;# List of hierarchical block design names "DesignA DesignB" ...
set HIERARCHICAL_CELLS             "$DESIGN_NAME" ;# List of hierarchical block cell instance names "u_DesignA u_DesignB" ...

##########################################################################################
# Library Setup Variables
##########################################################################################

# For the following variables, use a blank space to separate multiple entries.
# Example: set TARGET_LIBRARY_FILES "lib1.db lib2.db lib3.db"

#  Additional search path to be added to the default search path (used by all tools)
## k7: This messes up ICC when we run dc in topographical mode... just add for DC:
#set ADDITIONAL_SEARCH_PATH        "$synthesis_path/${DESIGN_NAME}_LIB/CEL";
set ADDITIONAL_SEARCH_PATH        "${synthesis_path}/results"
foreach {specific_cell_path} $cell_paths {
    set ADDITIONAL_SEARCH_PATH        "${specific_cell_path} $ADDITIONAL_SEARCH_PATH"
}
echo "Information: Added additional search path: $ADDITIONAL_SEARCH_PATH"



#  Target technology logical libraries (used by DC, DCCNT)
set TARGET_LIBRARY_FILES          ""
foreach {specific_lib_name} $lib_names {
    set TARGET_LIBRARY_FILES  "${specific_lib_name}_${typ_lib}.db $TARGET_LIBRARY_FILES"
}
echo "Information: Added additional library files: $TARGET_LIBRARY_FILES"


set ADDITIONAL_LINK_LIB_FILES     ""  ;#  Extra link logical libraries not included in TARGET_LIBRARY_FILES (used by DC, DCNXT)


#  List of max min library pairs "max1 min1 max2 min2 max3 min3"...
set MIN_LIBRARY_FILES             ""
foreach specific_lib_name $lib_names {
    set MIN_LIBRARY_FILES "${specific_lib_name}_${max_lib}.db
                           ${specific_lib_name}_${min_lib}.db
                           $MIN_LIBRARY_FILES"
}
echo "Information: Added min lib files: $MIN_LIBRARY_FILES"


#  Milkyway reference libraries (include IC Compiler ILMs here) (used by DC, DCNXT)
set MW_REFERENCE_LIB_DIRS         ""
#foreach specific_cell_path $cell_paths specific_lib_name $lib_names {
#    set MW_REFERENCE_LIB_DIRS "${specific_cell_path}/milkyway_eval/${specific_lib_name}.mw $MW_REFERENCE_LIB_DIRS"
#}
#echo "Information: Added additional MW reference library directories $MW_REFERENCE_LIB_DIRS"


set MW_REFERENCE_CONTROL_FILE     ""  ;#  Reference Control file to define the Milkyway reference libs


# Tcl file with library modifications for dont_use
set LIBRARY_DONT_USE_FILE        "${SCRIPT_PATH}/data/dont-use-layout.tcl"
#Tcl file for customized don't use list before first compile
set LIBRARY_DONT_USE_PRE_COMPILE_LIST "${SCRIPT_PATH}/data/dont-use-sim.tcl"
# Tcl file with library modifications for dont_use before incr compile
set LIBRARY_DONT_USE_PRE_INCR_COMPILE_LIST ""


##########################################################################################
# Multivoltage Common Variables
#
# Define the following multivoltage common variables for the reference methodology scripts 
# for multivoltage flows. 
# Use as few or as many of the following definitions as needed by your design.
##########################################################################################

set PD1                          ""           ;# Name of power domain/voltage area  1
set VA1_COORDINATES              {}           ;# Coordinates for voltage area 1
set MW_POWER_NET1                "VDD1"       ;# Power net for voltage area 1

set PD2                          ""           ;# Name of power domain/voltage area  2
set VA2_COORDINATES              {}           ;# Coordinates for voltage area 2
set MW_POWER_NET2                "VDD2"       ;# Power net for voltage area 2

set PD3                          ""           ;# Name of power domain/voltage area  3
set VA3_COORDINATES              {}           ;# Coordinates for voltage area 3
set MW_POWER_NET3                "VDD3"       ;# Power net for voltage area 3

set PD4                          ""           ;# Name of power domain/voltage area  4
set VA4_COORDINATES              {}           ;# Coordinates for voltage area 4
set MW_POWER_NET4                "VDD4"       ;# Power net for voltage area 4

puts "RM-Info: Completed script [info script]\n"

