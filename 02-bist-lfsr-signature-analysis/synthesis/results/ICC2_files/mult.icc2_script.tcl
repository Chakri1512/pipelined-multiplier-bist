set _DCG_ICC2_DIR_ [file dirname [file normalize [info script]]]



##################################################################
# Read Design
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/mult.v]} {
read_verilog ${_DCG_ICC2_DIR_}/mult.v -top mult
}



##################################################################
# Read settings
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/mult.settings.tcl]} {
source -continue_on_error ${_DCG_ICC2_DIR_}/mult.settings.tcl 
}



##################################################################
# Read SDC
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/mult.MCMM/top.tcl]} {
source -continue_on_error ${_DCG_ICC2_DIR_}/mult.MCMM/top.tcl 
}



##################################################################
# Read scan DEF
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/mult.scan.def]} {
read_def ${_DCG_ICC2_DIR_}/mult.scan.def 
}



##################################################################
# Read cell expansion data
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/mult.cell.exp]} {
read_cell_expansion -input ${_DCG_ICC2_DIR_}/mult.cell.exp 
}



