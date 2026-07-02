########################################
# Only necessary for running MODELSIM:
# 
# In your shell (I use tcsh): you may need to define the license file
# before running make:
#
# setenv LM_LICENSE_FILE /uusoc/facility/cad_tools/Mentor/common_license
#
MODELTECH_BIN=/uusoc/facility/cad_tools/Mentor/MSIM-S17/questasim/bin
CADTOOLS=/uusoc/facility/cad_common/local/bin/S22:/uusoc/facility/cad_common/local/bin/F19:/uusoc/facility/cad_common/local/bin/F18:/uusoc/facility/cad_common/local/bin/F17:/uusoc/facility/cad_common/local/bin/S17:/uusoc/facility/cad_common/local/bin/F16:/uusoc/facility/cad_common/local/bin/F15
# Add tools paths to PATH
PATH=.:/usr/share/Modules/bin:/usr/local/bin:/usr/bin:/usr/local/sbin:/usr/sbin:/usr/local/cuda/bin:/bin:${CADTOOLS}:${MODELTECH_BIN}
#
########################################


########################################
########################################
########################################
###### NOTE:
### Makefiles don't pass environment variables nicely.
### Therefore, these variables need to be set in the calling shell:
#
# For simulation:
# setenv LM_LICENSE_FILE /uusoc/facility/cad_tools/Mentor/common_license
#
# For synthesis:
#setenv SCRIPT_PATH ../scripts
#setenv DESIGN_NAME mult
#make syn

# ** when retiming:
#setenv RETIME_AMT 4
#setenv RETIMED_SUBMODULE mult
#setenv RETIME_OUTPUT_REG "RESULT"
#make syn

#synthesizing the Signature Analyzers
#setenv SCRIPT_PATH ../scripts
#setenv DESIGN_NAME sa16
#make syn

#synthesizing the LFSR
#setenv SCRIPT_PATH ../scripts
#setenv DESIGN_NAME lfsr16
#make syn

#synthesizing the multmode
#setenv SCRIPT_PATH ../scripts
#setenv DESIGN_NAME multmode
#make syn



#
# For layout, set LAYOUT_DENSITY, ASPECT_RATIO
# 
# You can override default (true or false) of: GATE_CLOCKP SCAN_TESTP GATE_POWERP
# You may also want to set in environment:
# CRITICAL_RANGE
# MAXIMUM_TRANSITION
# OUTPUT_LOAD_MULTIPLIER
#   or OPTIMIZATION_FLOW (hplp or hc -- high perf low power or high connectivity)

SCRIPT_PATH     = ../scripts
#DESIGN_NAME = mult
## Load multiplier is 1 with antenna interface in place, 12 without
#OUTPUT_LOAD_MULTIPLIER = 12

## Control modes:
GATE_CLOCKP   = false
SCAN_TESTP    = false
GATE_POWERP   = false
########################################
########################################
########################################



all: clean c_compile vcheck syn sim validate

## Make this clean everything but source files
## (or everything except what is needed for lab submission)
clean:
	-\rm test/GoldenResult
	-\rm test/VerilogResult
	-\rm goldenmodel/goldenmodel
	-\rm mult.dcopt.out

c_compile:	test/GoldenResult

vcheck:	synthesis/results/${DESIGN_NAME}.rtlopt.v

syn:	synthesis/results/${DESIGN_NAME}.mapped.v

sim:	simulation/work test/VerilogResult test/GoldenResult

wavesim:	simulation/work test/VerilogResult test/GoldenResult
	cd simulation; vsim work.tb_fast -do "chip_tb.tcl"

validate:	simulation/chip_tb.v test/VerilogResult test/GoldenResult
	diff -c test/GoldenResult test/VerilogResult


############################################################################
### Support functions:
############################################################################


## Compile the golden model
goldenmodel/goldenmodel: goldenmodel/goldenmodelsimple.cpp goldenmodel/goldenmodel.cpp
	#g++ -Wall -ggdb -O -o goldenmodel/goldenmodel goldenmodel/goldenmodelsimple.cpp
	g++ -Wall -ggdb -O -o goldenmodel/goldenmodel goldenmodel/goldenmodel.cpp

## Run the golden model to generate the self checking test bench input
test/GoldenResult: goldenmodel/goldenmodel
	goldenmodel/goldenmodel > test/GoldenResult

## Perform Verilog syntax check
synthesis/results/${DESIGN_NAME}.rtlopt.v:	synthesis/${DESIGN_NAME}.v synthesis/${DESIGN_NAME}.cstr.tcl
	echo "******** PERFORMING VERILOG CHECK OF ${DESIGN_NAME} ********"
	cd synthesis; syn-dc -f ${SCRIPT_PATH}/rm_dc_scripts/dc_check.tcl | tee ${DESIGN_NAME}.rtlopt.out
	- grep "^Warning:" synthesis/${DESIGN_NAME}.rtlopt.out
	- grep "^Error:" synthesis/${DESIGN_NAME}.rtlopt.out

## Compile the design
synthesis/results/${DESIGN_NAME}.mapped.v:	synthesis/results/${DESIGN_NAME}.rtlopt.v
	echo "******** PERFORMING SIMULATION SYNTHESIS OF ${DESIGN_NAME} ********"
	- cd synthesis; rm -fr WORK
	cd synthesis; syn-dc -f ${SCRIPT_PATH}/rm_dc_scripts/dc.tcl | tee ${DESIGN_NAME}.dcopt.out
	- cd synthesis; grep "^Warning:" ${DESIGN_NAME}.dcopt.out
	- cd synthesis; grep "^Error:" ${DESIGN_NAME}.dcopt.out
	- cd synthesis; grep "slack (\|min_delay/hold" ${DESIGN_NAME}.dcopt.out
	- cd synthesis; grep "slack (\|max_delay/setup" ${DESIGN_NAME}.dcopt.out

## Compile the standard cell library and the design
simulation/work:
	cd simulation; vlog /uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/verilog/cmos10sfrvt_a12_neg.v > work.log
	cd simulation; vlog ../synthesis/chip.v >> work.log
	cd simulation; vlog ../synthesis/results/mult.mapped.v >> work.log
	cd simulation; vlog ../synthesis/results/multmode.mapped.v >> work.log
	cd simulation; vlog ../synthesis/results/validate.mapped.v >> work.log
	cd simulation; vlog chip_tb.v >> work.log
	cd simulation; vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=../synthesis/results/mult.mapped.sdf \
		-sdftyp /dut/mode=../synthesis/results/multmode.mapped.sdf \
		-sdftyp /dut/val=../synthesis/results/validate.mapped.sdf \
		work.chip_tb -o tb_fast >> work.log
	-\grep Error simulation/work.log

## Simulate the example
## To see waveforms, in modelsim do:
## > vsim -novopt -sdftyp /${DESIGN_NAME}=${DESIGN_NAME}.dcopt.sdf -t ps work.${DESIGN_NAME}
## > do ${DESIGN_NAME}.do
test/VerilogResult: simulation/work simulation/chip_tb.v test/GoldenResult
	cd simulation; vsim -c work.tb_fast -do "run -all"  > vsim.log
	cd simulation; tail vsim.log

