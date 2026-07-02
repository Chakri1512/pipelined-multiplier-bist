* 7nm Implementation of f = abc + cd
* 
* Node mapping:
* gnd = 0 (default)
* vdd = power supply
* a, b, c, d = inputs
* out = output
* internal nodes: n1, n2, n3, n4, n5, n6, y

* First stage (AOI gate) - Pull-down Network
* Series path for abc term
M1 n1  a   0   0  nfet  L=11n  NFIN=2   M=1
M2 n2  b   n1  0  nfet  L=11n  NFIN=2   M=1
M3 y   c   n2  0  nfet  L=11n  NFIN=2   M=1

* Series path for cd term
M4 n3  c   0   0  nfet  L=11n  NFIN=3   M=1
M5 y   d   n3  0  nfet  L=11n  NFIN=3   M=1

* First stage (AOI gate) - Pull-up Network
* Parallel connections for (abc)' term
M6 y   a   n4  vdd pfet  L=11n  NFIN=4   M=1
M7 n4  b   n5  vdd pfet  L=11n  NFIN=4   M=1
M8 n5  c   vdd vdd pfet  L=11n  NFIN=4   M=1

* Parallel connections for (cd)' term
M9 y   c   n6  vdd pfet  L=11n  NFIN=6   M=1
M10 n6  d   vdd vdd pfet  L=11n  NFIN=6   M=1

* Second stage (Inverter)
M11 out y   0   0   nfet  L=11n  NFIN=4   M=1
M12 out y   vdd vdd pfet  L=11n  NFIN=8   M=1

* Output load gate - connected to gate as specified
M99 0   out 0   0   nfet  L=11n  NFIN=60   M=1