* 32nm Implementation of f = abc + cd
* 
* Node mapping:
* gnd = 0 (default)
* vdd = power supply
* a, b, c, d = inputs
* out = output
* internal nodes: n1, n2, n3, n4, n5, n6, y

* First stage (AOI gate) - Pull-down Network
* Series path for abc term
M1 n1  a   0   0  nmos  L=32n  W=100n  AD=6.4f   AS=6.4f   PD=228n   PS=228n   M=1
M2 n2  b   n1  0  nmos  L=32n  W=100n  AD=6.4f   AS=6.4f   PD=228n   PS=228n   M=1
M3 y   c   n2  0  nmos  L=32n  W=100n  AD=6.4f   AS=6.4f   PD=228n   PS=228n   M=1

* Series path for cd term
M4 n3  c   0   0  nmos  L=32n  W=150n  AD=9.6f   AS=9.6f   PD=278n   PS=278n   M=1
M5 y   d   n3  0  nmos  L=32n  W=150n  AD=9.6f   AS=9.6f   PD=278n   PS=278n   M=1

* First stage (AOI gate) - Pull-up Network
* Parallel connections for (abc)' term
M6 y   a   n4  vdd pmos  L=32n  W=200n  AD=12.8f  AS=12.8f  PD=328n   PS=328n   M=1
M7 n4  b   n5  vdd pmos  L=32n  W=200n  AD=12.8f  AS=12.8f  PD=328n   PS=328n   M=1
M8 n5  c   vdd vdd pmos  L=32n  W=200n  AD=12.8f  AS=12.8f  PD=328n   PS=328n   M=1

* Parallel connections for (cd)' term
M9 y   c   n6  vdd pmos  L=32n  W=300n  AD=19.2f  AS=19.2f  PD=428n   PS=428n   M=1
M10 n6  d   vdd vdd pmos  L=32n  W=300n  AD=19.2f  AS=19.2f  PD=428n   PS=428n   M=1

* Second stage (Inverter)
M11 out y   0   0   nmos  L=32n  W=200n  AD=12.8f  AS=12.8f  PD=328n   PS=328n   M=1
M12 out y   vdd vdd pmos  L=32n  W=400n  AD=25.6f  AS=25.6f  PD=528n   PS=528n   M=1

* Output load gate - connected to gate as specified
M99 0   out 0   0   nmos  L=32n  W=3000n  AD=192f   AS=192f   PD=3128n  PS=3128n   M=1