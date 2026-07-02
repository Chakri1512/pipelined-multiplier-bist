* MIS characterization of 2-input NAND gates in a 130nm process
* 
* This is a netlist of two NAND gates that each drive a FO15 load
* 
* Node mapping:
* gnd = 0 (default)

*  D  G   S   B
M3 i0 a0   0   0  nmos  L=130n W=650n AD=1.69e-25 AS=3.90e-25 PD=390n PS=1950n M=1
M2 o0 b0  i0   0  nmos  L=130n W=650n AD=3.90e-25 AS=1.69e-25 PD=1950n PS=390n M=1
M1 o0 b0 vdd vdd  pmos  L=130n W=650n AD=3.90e-25 AS=3.90e-25 PD=780n PS=1950n M=1
M0 o0 a0 vdd vdd  pmos  L=130n W=650n AD=3.90e-25 AS=3.90e-25 PD=780n PS=1950n M=1
* output load gate - 15x size of input transistor
M90 0 o0 0 0 nmos  L=130n W=9750n AD=25.35e-25 AS=25.35e-25 PD=9880n PS=9880n M=1

*  D  G   S   B
M7 i1 a1   0   0  nmos  L=130n W=650n AD=1.69e-25 AS=3.90e-25 PD=390n PS=1950n M=1
M6 o1 b1  i1   0  nmos  L=130n W=650n AD=3.90e-25 AS=1.69e-25 PD=1950n PS=390n M=1
M5 o1 b1 vdd vdd  pmos  L=130n W=650n AD=3.90e-25 AS=3.90e-25 PD=780n PS=1950n M=1
M4 o1 a1 vdd vdd  pmos  L=130n W=650n AD=3.90e-25 AS=3.90e-25 PD=780n PS=1950n M=1
* output load gate - 15x size of input transistor
M91 0 o1 0 0 nmos  L=130n W=9750n AD=25.35e-25 AS=25.35e-25 PD=9880n PS=9880n M=1