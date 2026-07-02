* MIS characterization of 2-input NAND gates in a 65nm process
* 
* This is a netlist of two NAND gates that each drive a FO5 load
* 
* Node mapping:
* gnd = 0 (default)

*  D  G   S   B
M3 i0 a0   0   0  nmos  L=65n W=325n AD=21f AS=49f PD=130n PS=625n M=1
M2 o0 b0  i0   0  nmos  L=65n W=325n AD=49f AS=21f PD=625n PS=130n M=1
M1 o0 b0 vdd vdd  pmos  L=65n W=325n AD=49f AS=49f PD=300n PS=625n M=1
M0 o0 a0 vdd vdd  pmos  L=65n W=325n AD=49f AS=49f PD=300n PS=625n M=1
* output load gate
M90 0 o0 0 0 nmos  L=65n W=3250n AD=425f AS=425f PD=2145n PS=2145n M=1

*  D  G   S   B
M7 i1 a1   0   0  nmos  L=65n W=325n AD=21f AS=49f PD=130n PS=625n M=1
M6 o1 b1  i1   0  nmos  L=65n W=325n AD=49f AS=21f PD=625n PS=130n M=1
M5 o1 b1 vdd vdd  pmos  L=65n W=325n AD=49f AS=49f PD=300n PS=625n M=1
M4 o1 a1 vdd vdd  pmos  L=65n W=325n AD=49f AS=49f PD=300n PS=625n M=1
* output load gate
M91 0 o1 0 0 nmos  L=65n W=3250n AD=425f AS=425f PD=2145n PS=2145n M=1

