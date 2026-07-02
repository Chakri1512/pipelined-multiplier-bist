* MIS characterization of 2-input NAND gates in a 32nm process
* 
* This is a netlist of two NAND gates that each drive a FO15 load
* 
* Node mapping:
* gnd = 0 (default)

*  D  G   S   B
M3 i0 a0   0   0  nmos  L=32n W=160n AD=1.024e-25 AS=2.432e-25 PD=96.0n PS=480n M=1
M2 o0 b0  i0   0  nmos  L=32n W=160n AD=2.432e-25 AS=1.024e-25 PD=480n PS=96.0n M=1
M1 o0 b0 vdd vdd  pmos  L=32n W=160n AD=2.432e-25 AS=2.432e-25 PD=192n PS=480n M=1
M0 o0 a0 vdd vdd  pmos  L=32n W=160n AD=2.432e-25 AS=2.432e-25 PD=192n PS=480n M=1
* output load gate - 15x size of input transistor
M90 0 o0 0 0 nmos  L=32n W=2400n AD=15.36e-25 AS=15.36e-25 PD=2432n PS=2432n M=1

*  D  G   S   B
M7 i1 a1   0   0  nmos  L=32n W=160n AD=1.024e-25 AS=2.432e-25 PD=96.0n PS=480n M=1
M6 o1 b1  i1   0  nmos  L=32n W=160n AD=2.432e-25 AS=1.024e-25 PD=480n PS=96.0n M=1
M5 o1 b1 vdd vdd  pmos  L=32n W=160n AD=2.432e-25 AS=2.432e-25 PD=192n PS=480n M=1
M4 o1 a1 vdd vdd  pmos  L=32n W=160n AD=2.432e-25 AS=2.432e-25 PD=192n PS=480n M=1
* output load gate - 15x size of input transistor
M91 0 o1 0 0 nmos  L=32n W=2400n AD=15.36e-25 AS=15.36e-25 PD=2432n PS=2432n M=1