* 130nm Implementation of f = abc + cd
* 
* Node mapping:
* gnd = 0 (default)
* vdd = power supply
* a, b, c, d = inputs
* out = output
* internal nodes: n1, n2, n3, n4, n5, n6, y

* First stage (AOI gate) - Pull-down Network
* Series path for abc term
M1 n1  a   0   0  nmos  L=130n  W=300n  AD=78f   AS=78f   PD=820n   PS=820n   M=1
M2 n2  b   n1  0  nmos  L=130n  W=300n  AD=78f   AS=78f   PD=820n   PS=820n   M=1
M3 y   c   n2  0  nmos  L=130n  W=300n  AD=78f   AS=78f   PD=820n   PS=820n   M=1

* Series path for cd term
M4 n3  c   0   0  nmos  L=130n  W=450n  AD=117f  AS=117f  PD=970n   PS=970n   M=1
M5 y   d   n3  0  nmos  L=130n  W=450n  AD=117f  AS=117f  PD=970n   PS=970n   M=1

* First stage (AOI gate) - Pull-up Network
* Parallel connections for (abc)' term
M6 y   a   n4  vdd pmos  L=130n  W=600n  AD=156f  AS=156f  PD=1120n  PS=1120n   M=1
M7 n4  b   n5  vdd pmos  L=130n  W=600n  AD=156f  AS=156f  PD=1120n  PS=1120n   M=1
M8 n5  c   vdd vdd pmos  L=130n  W=600n  AD=156f  AS=156f  PD=1120n  PS=1120n   M=1

* Parallel connections for (cd)' term
M9 y   c   n6  vdd pmos  L=130n  W=900n  AD=234f  AS=234f  PD=1420n  PS=1420n   M=1
M10 n6  d   vdd vdd pmos  L=130n  W=900n  AD=234f  AS=234f  PD=1420n  PS=1420n   M=1

* Second stage (Inverter)
M11 out y   0   0   nmos  L=130n  W=600n  AD=156f  AS=156f  PD=1120n  PS=1120n   M=1
M12 out y   vdd vdd pmos  L=130n  W=1200n AD=312f  AS=312f  PD=1720n  PS=1720n   M=1

* Output load gate - connected to gate as specified
M99 0   out 0   0   nmos  L=130n  W=9000n  AD=2340f AS=2340f PD=9820n  PS=9820n   M=1