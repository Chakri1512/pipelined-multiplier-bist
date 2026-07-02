########################################
# Makefile for Lab 6
########################################

# Tools and library paths
MODELTECH_BIN = /uusoc/facility/cad_tools/Mentor/MSIM-S17/questasim/bin
ARTISAN_LIB = /uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/verilog/cmos10sfrvt_a12_neg.v
CADTOOLS=/uusoc/facility/cad_common/local/bin/S22:/uusoc/facility/cad_common/local/bin/F19:/uusoc/facility/cad_common/local/bin/F18:/uusoc/facility/cad_common/local/bin/F17:/uusoc/facility/cad_common/local/bin/S17:/uusoc/facility/cad_common/local/bin/F16:/uusoc/facility/cad_common/local/bin/F15
PATH := .:/usr/share/Modules/bin:/usr/local/bin:/usr/bin:/usr/local/sbin:/usr/sbin:/bin:$(CADTOOLS):$(MODELTECH_BIN)

# Design and testbench
DESIGN_FILE = /home/u1538580/Adv_VLSI/Lab_6/designs.v
TESTBENCH   = /home/u1538580/Adv_VLSI/Lab_6/async-testbench.tcl

# Pipeline design modules
PIPELINES = \
	pipeline_bm \
	pipeline_c \
	pipeline_mixed \
	pipeline_bm_d3 \
	pipeline_c_d3 \
	pipeline_mixed_d

########################################
# Default: run everything
########################################
all: clean compile $(PIPELINES)

########################################
# Clean simulation artifacts
########################################
clean:
	@echo "Cleaning all simulation output..."
	-rm -rf transcript vsim.wlf work *.log *.vstf *.vcd
	@echo "Clean complete."

########################################
# Create work library and compile Verilog
########################################
compile: 
	vlib work
	@echo "Compiling Artisan Library..." | tee compile.log
	vlog $(ARTISAN_LIB) | tee -a compile.log
	@echo "Compiling designs.v..." | tee -a compile.log
	vlog $(DESIGN_FILE) | tee -a compile.log
	@echo "Compilation complete. See compile.log"


########################################
# Individual simulation targets with logging
########################################

pipeline_bm: compile
	@echo "Simulating pipeline_bm..." | tee pipeline_bm.log
	vsim  -vopt work.pipeline_bm -do "do $(TESTBENCH)" | tee -a pipeline_bm.log
	@grep -E "Warning:|Error:" pipeline_bm.log || echo "No warnings or errors."

pipeline_c: compile
	@echo "Simulating pipeline_c..." | tee pipeline_c.log
	vsim -novopt work.pipeline_c -do "$(TESTBENCH)" | tee -a pipeline_c.log
	@grep -E "Warning:|Error:" pipeline_c.log || echo "No warnings or errors."

pipeline_mixed: compile
	@echo "Simulating pipeline_mixed..." | tee pipeline_mixed.log
	vsim -novopt work.pipeline_mixed -do "$(TESTBENCH)" | tee -a pipeline_mixed.log
	@grep -E "Warning:|Error:" pipeline_mixed.log || echo "No warnings or errors."

pipeline_bm_d3: compile
	@echo "Simulating pipeline_bm_d3..." | tee pipeline_bm_d3.log
	vsim -novopt work.pipeline_bm_d3 -do "$(TESTBENCH)" | tee -a pipeline_bm_d3.log
	@grep -E "Warning:|Error:" pipeline_bm_d3.log || echo "No warnings or errors."

pipeline_c_d3: compile
	@echo "Simulating pipeline_c_d3..." | tee pipeline_c_d3.log
	vsim -novopt work.pipeline_c_d3 -do "$(TESTBENCH)" | tee -a pipeline_c_d3.log
	@grep -E "Warning:|Error:" pipeline_c_d3.log || echo "No warnings or errors."

pipeline_mixed_d: compile
	@echo "Simulating pipeline_mixed_d..." | tee pipeline_mixed_d.log
	vsim -novopt work.pipeline_mixed_d -do "$(TESTBENCH)" | tee -a pipeline_mixed_d.log
	@grep -E "Warning:|Error:" pipeline_mixed_d.log || echo "No warnings or errors."

########################################
# View waveform in GUI for any module
# Usage: make wave_pipeline_c
########################################
wave_%: compile
	$(MODELTECH_BIN)/vsim -novopt work.$* -do "do $(TESTBENCH)"

########################################
# Print simulation metrics from logs
########################################
results:
	@echo "========== Lab 6 Results =========="
	@for design in $(PIPELINES); do \
		echo "--- $$design ---"; \
		grep -E "Buffering depth|Forward Latency|Backward Latency|Max Cycle Time" $$design.log || echo "No output in $$design.log"; \
		echo ""; \
	done

########################################
# Check logs for warnings and errors
########################################
checklogs:
	@echo "========== Checking All Logs =========="
	@for log in compile.log pipeline_*.log; do \
		if test -f $$log; then \
			echo "--- $$log ---"; \
			grep -E "Warning:|Error:" $$log || echo "No warnings or errors."; \
			echo ""; \
		fi \
	done
