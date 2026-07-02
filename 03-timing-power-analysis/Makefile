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

SCRIPT_PATH     = /home/u1538580/Adv_VLSI/Lab_3/scripts
TIMING_PATH     = /home/u1538580/Adv_VLSI/Lab_3/PrimeTime
SYNTH_RESULTS   = /home/u1538580/Adv_VLSI/Lab_3/synthesis/results
SIM_DIR         = /home/u1538580/Adv_VLSI/Lab_3/simulation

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
	-\rm $(SYNTH_RESULTS)/*.power
	-\rm $(SYNTH_RESULTS)/*.pt.*
	-\rm $(SIM_DIR)/*.vcd

c_compile:	test/GoldenResult

vcheck:	synthesis/results/${DESIGN_NAME}.rtlopt.v

syn:	synthesis/results/${DESIGN_NAME}.mapped.v

sim:	simulation/work test/VerilogResult test/GoldenResult

wavesim:	simulation/work test/VerilogResult test/GoldenResult
	cd simulation; vsim work.tb_fast -do "chip_tb.tcl"

validate:	simulation/chip_tb.v test/VerilogResult test/GoldenResult
	diff -c test/GoldenResult test/VerilogResult

## Lab 3 Additions ##

# Generate VCD file for power analysis
# Generate VCD file for power analysis
# Generate VCD file for power analysis
vcd:
	@echo "Generating VCD file for power analysis..."
	cd simulation; vlog /uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/verilog/cmos10sfrvt_a12_neg.v > vcd_work.log
	cd simulation; vlog ../synthesis/chip.v >> vcd_work.log
	cd simulation; vlog ../synthesis/results/mult.mapped.v >> vcd_work.log
	cd simulation; vlog ../synthesis/results/multmode.mapped.v >> vcd_work.log
	cd simulation; vlog ../synthesis/results/validate.mapped.v >> vcd_work.log
	cd simulation; vlog chip_tb.v >> vcd_work.log
	cd simulation; vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=../synthesis/results/mult.mapped.sdf \
		-sdftyp /dut/mode=../synthesis/results/multmode.mapped.sdf \
		-sdftyp /dut/val=../synthesis/results/validate.mapped.sdf \
		work.chip_tb -o tb_vcd >> vcd_work.log
	cd simulation; vsim -c work.tb_vcd -do "run -all; quit" > vcd_sim.log
	@echo "VCD file generated: simulation/mult.vcd"

# Power analysis
power: 
	@echo "Running power analysis with PrimeTime..."
	cd $(TIMING_PATH) && syn-pt -f $(TIMING_PATH)/prelayout-power.tcl | tee ${DESIGN_NAME}.power.log
	@echo "Power analysis complete. Results in $(TIMING_PATH)/${DESIGN_NAME}.pt.power"
	@echo "================== Power Summary ================="
	@grep "Total Power" $(TIMING_PATH)/${DESIGN_NAME}.pt.power || echo "Power results not found"
# Timing analysis
timing:
	# Timing analysis
	@echo "Updating prelayout-timing.tcl script with analysis commands..."
	@cp $(TIMING_PATH)/prelayout-timing.tcl $(TIMING_PATH)/prelayout-timing.tcl.bak
	@grep -v "exit" $(TIMING_PATH)/prelayout-timing.tcl > $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "# Automatically added timing analysis commands" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "update_timing" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "check_timing" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "# Critical paths report" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "report_timing -path_type full -delay_type max -max_paths 3 > \$$design_name.critical_paths.txt" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "# Input to register delays" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "report_timing -from [get_ports *] -to [get_pins -hierarchical *D] -max_paths 5 > \$$design_name.in2reg.txt" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "# Register to register delays" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "report_timing -from [get_pins -hierarchical *Q] -to [get_pins -hierarchical *D] -max_paths 5 > \$$design_name.reg2reg.txt" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "# Register to output delays" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "report_timing -from [get_pins -hierarchical *Q] -to [get_ports *] -max_paths 5 > \$$design_name.reg2out.txt" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "# Clock network delays" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "report_timing -from [get_ports CLK] -to [get_pins -hierarchical *CK] -max_paths 5 > \$$design_name.clknet.txt" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@echo "exit" >> $(TIMING_PATH)/prelayout-timing.tcl.tmp
	@mv $(TIMING_PATH)/prelayout-timing.tcl.tmp $(TIMING_PATH)/prelayout-timing.tcl
	@echo "Running timing analysis with PrimeTime..."
	cd $(TIMING_PATH) && syn-pt -f prelayout-timing.tcl | tee ${DESIGN_NAME}.timing.log
	@echo "Restoring original prelayout-timing.tcl..."
	@mv $(TIMING_PATH)/prelayout-timing.tcl.bak $(TIMING_PATH)/prelayout-timing.tcl
	@echo "Timing analysis complete. Results in $(TIMING_PATH)/$(DESIGN_NAME).*.txt"
# Generate corner SDF files
corners:
	@echo "Generating corner SDF files..."
	cd $(TIMING_PATH) && syn-pt -f $(TIMING_PATH)/prelayout-sdf-gen.tcl | tee ${DESIGN_NAME}.sdfgen.log
	@echo "Making sure results directory exists..."
	mkdir -p $(TIMING_PATH)/results
	@echo "Fixing SDF files with emacs script..."
	cd $(TIMING_PATH)/results && emacs -batch -l $(TIMING_PATH)/fix-corner-sdf.el -f fix-corner-sdf ${DESIGN_NAME}.mapped.ff_1p21v_m40c.pt.sdf
	cd $(TIMING_PATH)/results && emacs -batch -l $(TIMING_PATH)/fix-corner-sdf.el -f fix-corner-sdf ${DESIGN_NAME}.mapped.ss_0p8v_125c.pt.sdf
	@echo "Corner SDF files generated and fixed"

# Validate fast corner
validate_fast: simulation/work
	@echo "Validating fast corner..."
	cd $(SIM_DIR) && vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=$(TIMING_PATH)/results/${DESIGN_NAME}.mapped.ff_1p21v_m40c.pt.sdf \
		-sdftyp /dut/mode=$(SYNTH_RESULTS)/multmode.mapped.sdf \
		-sdftyp /dut/val=$(SYNTH_RESULTS)/validate.mapped.sdf \
		+sdf_min_delay_factor=3.0 \
		work.chip_tb -o tb_fast_corner
	cd $(SIM_DIR) && vsim -c -sdfnoerror work.tb_fast_corner -do "run -all; quit" | tee validate_fast.log
	@echo "Fast corner validation complete"
	@grep "TEST COMPLETE" $(SIM_DIR)/validate_fast.log || echo "Fast corner validation failed"

#validate slow corner
validate_slow: simulation/work
	@echo "Validating slow corner..."
	cd $(SIM_DIR) && vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=$(TIMING_PATH)/results/${DESIGN_NAME}.mapped.ss_0p8v_125c.pt.sdf \
		-sdftyp /dut/mode=$(SYNTH_RESULTS)/multmode.mapped.sdf \
		-sdftyp /dut/val=$(SYNTH_RESULTS)/validate.mapped.sdf \
		work.chip_tb -o tb_slow_corner
	cd $(SIM_DIR) && vsim -c work.tb_slow_corner -do "run -all; quit" | tee validate_slow.log
	@echo "Slow corner validation complete"
	@grep "TEST COMPLETE" $(SIM_DIR)/validate_slow.log || echo "Slow corner validation failed"

	# Waveform generation targets for corner analysis

# Generate waveforms for fast corner with main signals only
wave_fast: simulation/work
	@echo "Generating waveforms for fast corner..."
	cd $(SIM_DIR) && vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=$(TIMING_PATH)/results/${DESIGN_NAME}.mapped.ff_1p21v_m40c.pt.sdf \
		-sdftyp /dut/mode=$(SYNTH_RESULTS)/multmode.mapped.sdf \
		-sdftyp /dut/val=$(SYNTH_RESULTS)/validate.mapped.sdf \
		+sdf_min_delay_factor=3.0 \
		work.chip_tb -o tb_fast_corner
	cd $(SIM_DIR) && vsim -gui work.tb_fast_corner -do "add wave -position insertpoint sim:/chip_tb/dut/fn/CLK; add wave -position insertpoint sim:/chip_tb/dut/fn/RESET; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/A; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/B; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/RESULT; run 3000ns; write wave ${DESIGN_NAME}_fast.wlf;" | tee wave_fast.log
	@echo "Fast corner waveforms generated: $(SIM_DIR)/${DESIGN_NAME}_fast.wlf"

# Generate waveforms for slow corner with main signals only
wave_slow: simulation/work
	@echo "Generating waveforms for slow corner..."
	cd $(SIM_DIR) && vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=$(TIMING_PATH)/results/${DESIGN_NAME}.mapped.ss_0p8v_125c.pt.sdf \
		-sdftyp /dut/mode=$(SYNTH_RESULTS)/multmode.mapped.sdf \
		-sdftyp /dut/val=$(SYNTH_RESULTS)/validate.mapped.sdf \
		work.chip_tb -o tb_slow_corner
	cd $(SIM_DIR) && vsim -gui work.tb_slow_corner -do "add wave -position insertpoint sim:/chip_tb/dut/fn/CLK; add wave -position insertpoint sim:/chip_tb/dut/fn/RESET; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/A; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/B; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/RESULT; run 3000ns; write wave ${DESIGN_NAME}_slow.wlf;" | tee wave_slow.log
	@echo "Slow corner waveforms generated: $(SIM_DIR)/${DESIGN_NAME}_slow.wlf"

# Generate waveforms for typical corner with main signals only
wave_typical: simulation/work
	@echo "Generating waveforms for typical corner..."
	cd $(SIM_DIR) && vopt +acc=npr+/chip_tb. -sdftyp /dut/fn=$(SYNTH_RESULTS)/${DESIGN_NAME}.mapped.sdf \
		-sdftyp /dut/mode=$(SYNTH_RESULTS)/multmode.mapped.sdf \
		-sdftyp /dut/val=$(SYNTH_RESULTS)/validate.mapped.sdf \
		work.chip_tb -o tb_typical
	cd $(SIM_DIR) && vsim -gui work.tb_typical -do "add wave -position insertpoint sim:/chip_tb/dut/fn/CLK; add wave -position insertpoint sim:/chip_tb/dut/fn/RESET; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/A; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/B; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/RESULT; run 3000ns; write wave ${DESIGN_NAME}_typical.wlf;" | tee wave_typical.log
	@echo "Typical corner waveforms generated: $(SIM_DIR)/${DESIGN_NAME}_typical.wlf"

# Generate waveforms for all corners
waves: wave_typical wave_fast wave_slow
	@echo "All corner waveforms generated"

# Take screenshots of the waveforms for your report
wave_screenshots: 
	@echo "Taking screenshots of waveforms..."
	cd $(SIM_DIR) && vsim -gui work.tb_fast_corner -do "add wave -position insertpoint sim:/chip_tb/dut/fn/CLK; add wave -position insertpoint sim:/chip_tb/dut/fn/RESET; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/A; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/B; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/RESULT; run 3000ns; write image ${DESIGN_NAME}_fast_wave.png; quit" 
	cd $(SIM_DIR) && vsim -gui work.tb_slow_corner -do "add wave -position insertpoint sim:/chip_tb/dut/fn/CLK; add wave -position insertpoint sim:/chip_tb/dut/fn/RESET; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/A; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/B; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/RESULT; run 3000ns; write image ${DESIGN_NAME}_slow_wave.png; quit"
	cd $(SIM_DIR) && vsim -gui work.tb_typical -do "add wave -position insertpoint sim:/chip_tb/dut/fn/CLK; add wave -position insertpoint sim:/chip_tb/dut/fn/RESET; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/A; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/B; add wave -position insertpoint -hex sim:/chip_tb/dut/fn/RESULT; run 3000ns; write image ${DESIGN_NAME}_typical_wave.png; quit"
	@echo "Waveform screenshots saved in simulation directory"
	
# Generate summary report
report:
	@echo "Generating timing and power summary report..."
	@echo "========== Timing and Power Report ==========" > timing_power_report.txt
	@echo "Design: ${DESIGN_NAME}" >> timing_power_report.txt
	@echo "Date: $(shell date)" >> timing_power_report.txt
	@echo "" >> timing_power_report.txt
	@echo "--- Timing Summary ---" >> timing_power_report.txt
	@grep "data arrival time" $(SYNTH_RESULTS)/${DESIGN_NAME}.timing.log | tail -1 >> timing_power_report.txt || echo "No timing data available" >> timing_power_report.txt
	@echo "" >> timing_power_report.txt
	@echo "--- Power Summary ---" >> timing_power_report.txt
	@grep "Total Power" $(SYNTH_RESULTS)/${DESIGN_NAME}.pt.power | tail -1 >> timing_power_report.txt || echo "No power data available" >> timing_power_report.txt
	@echo "" >> timing_power_report.txt
	@echo "--- Corner Analysis ---" >> timing_power_report.txt
	@echo "Fast Corner: $(shell grep "TEST COMPLETE" $(SIM_DIR)/validate_fast.log || echo "Failed")" >> timing_power_report.txt
	@echo "Slow Corner: $(shell grep "TEST COMPLETE" $(SIM_DIR)/validate_slow.log || echo "Failed")" >> timing_power_report.txt
	@echo "Report generated: timing_power_report.txt"

# Lab 3 complete analysis flow
lab3: vcd power corners validate_fast validate_slow report
	@echo "Lab 3 analysis complete!"
	@echo "Check the following files for results:"
	@echo "  - $(SYNTH_RESULTS)/${DESIGN_NAME}.pt.power"
	@echo "  - $(SYNTH_RESULTS)/${DESIGN_NAME}.timing.log"
	@echo "  - $(SIM_DIR)/validate_fast.log"
	@echo "  - $(SIM_DIR)/validate_slow.log"
	@echo "  - timing_power_report.txt"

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

## Help target to show available commands
help:
	@echo "Available targets:"
	@echo "  all          - Run original lab flow (clean, compile, check, synthesize, simulate, validate)"
	@echo "  vcd          - Generate VCD file for power analysis"
	@echo "  timing       - Run timing analysis with PrimeTime"
	@echo "  power        - Run power analysis with PrimeTime"
	@echo "  corners      - Generate and fix corner SDF files"
	@echo "  validate_fast - Validate design at fast corner"
	@echo "  validate_slow - Validate design at slow corner"
	@echo "  report       - Generate summary report"
	@echo "  lab3         - Run complete Lab 3 analysis flow"
	@echo "  clean        - Remove generated files"
	@echo "  help         - Show this help message"