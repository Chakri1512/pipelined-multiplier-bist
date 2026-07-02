* MIS characterization of 2-input NAND gates in a 7nm FinFET process
* 
* This is a netlist of two NAND gates that each drive a FO15 load
* 
* Node mapping:
* gnd = 0 (default)

*  D  G   S   B
M3 i0 a0   0   0  nfet  L=11n NFIN=2
M2 o0 b0  i0   0  nfet  L=11n NFIN=2
M1 o0 b0 vdd vdd  pfet  L=11n NFIN=2
M0 o0 a0 vdd vdd  pfet  L=11n NFIN=2
* output load gate - 15x size of input gate
M90 0 o0 0 0 nfet  L=11n NFIN=30

*  D  G   S   B
M7 i1 a1   0   0  nfet  L=11n NFIN=2
M6 o1 b1  i1   0  nfet  L=11n NFIN=2
M5 o1 b1 vdd vdd  pfet  L=11n NFIN=2
M4 o1 a1 vdd vdd  pfet  L=11n NFIN=2
* output load gate - 15x size of input gate
M91 0 o1 0 0 nfet  L=11n NFIN=30