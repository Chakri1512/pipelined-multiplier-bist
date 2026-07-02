* * 130nm Inverter driving a load
* * 
* * Node mapping:
* * gnd = 0 (default)
* 
* *    D  G   S   B
* M0 out in   0   0  nmos  L=130n W=300n AD=78f  AS=78f  PD=820n  PS=820n  M=1
* M1 out in vdd vdd  pmos  L=130n W=600n AD=156f AS=156f PD=1120n PS=1120n M=1
* 
* * output load gate
* M99 0 out   0   0  nmos  L=130n W=9000n AD=760f AS=760f PD=4000n PS=4000n M=1
* 
* 
* 
* * 32nm Inverter driving a load
* * 
* * Node mapping:
* * gnd = 0 (default)
* 
* *    D  G   S   B
* M0 out in   0   0  nmos  L=32n W=100n AD=6.4f  AS=6.4f  PD=228n PS=228n M=1
* M1 out in vdd vdd  pmos  L=32n W=200n AD=12.8f AS=12.8f PD=328n PS=328n M=1
* 
* * output load gate
* M99 0 out   0   0  nmos  L=32n W=3000n AD=760f AS=760f PD=4000n PS=4000n M=1
* 

* 7nm Inverter driving a load
* 
* Node mapping:
* gnd = 0 (default)

*    D  G   S   B
M0 out in   0   0  nfet  L=11n NFIN=2
M1 out in vdd vdd  pfet  L=11n NFIN=4

* output load gate
M99 0 out   0   0  nfet  L=11n NFIN=60

