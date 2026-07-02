########################################
# Only necessary for running MODELSIM:
# 
# In your shell (I use tcsh): you may need to define the license file
# before running make:
#
LM_LICENSE_FILE = /uusoc/facility/cad_tools/Mentor/common_license
#
MODELTECH_BIN=/uusoc/facility/cad_tools/Mentor/MSIM-S17/questasim/bin
CADTOOLS=/uusoc/facility/cad_common/local/bin/S22:/uusoc/facility/cad_common/local/bin/F19:/uusoc/facility/cad_common/local/bin/F18:/uusoc/facility/cad_common/local/bin/F17:/uusoc/facility/cad_common/local/bin/S17:/uusoc/facility/cad_common/local/bin/F16:/uusoc/facility/cad_common/local/bin/F15
# Add tools paths to PATH
PATH=.:/usr/share/Modules/bin:/usr/local/bin:/usr/bin:/usr/local/sbin:/usr/sbin:/usr/local/cuda/bin:/bin:${CADTOOLS}:${MODELTECH_BIN}
#
########################################


all: clean c_compile syn vcheck sim validate

clean:
	-\rm verification/GoldenResult
	-\rm verification/VerilogResult
	-\rm verification/goldenmodel
	-\rm synthesis/mult.dcopt.out

c_compile:
	g++ -Wall -ggdb -O -o verification/goldenmodel verification/goldenmodel.cpp
	#g++ -Wall -ggdb -O -o goldenmodel/goldenmodel goldenmodel/goldenmodelsimple.cpp
	verification/goldenmodel > verification/GoldenResult

vcheck:
	cd synthesis; ./mult.rtlopt.csh

syn:
	cd synthesis; ./mult.dcopt.csh


sim:
	cd simulation; vlog /uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/verilog/cmos10sfrvt_a12_neg.v
	cd simulation; vlog ../synthesis/mult.dcopt.v
	cd simulation; vsim -sdftyp /mult=../synthesis/mult.dcopt.sdf -t ps -do mult.do work.mult

validate:
	diff -c verification/GoldenResult verification/VerilogResult
