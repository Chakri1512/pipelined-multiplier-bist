README.txt - Lab 4: Transistor-Level Implementation of f = abc + cd

CIRCUIT DESCRIPTION:
I've implemented the logic function f = abc + cd using a two-stage approach. The first stage is an AOI (AND-OR-INVERT) gate that computes y = (abc + cd)', followed by an inverter to produce the final output f = abc + cd. This design was chosen to optimize the energy-delay product (eτ) while adhering to the minimum transistor size requirements for each technology node.

DIRECTORY STRUCTURE:
- README.txt: This file containing project description and analysis
- f7.sp: 7nm FinFET circuit implementation
- f7.control: Control file for 7nm testing
- f32.sp: 32nm circuit implementation 
- f32.control: Control file for 32nm testing
- f130.sp: 130nm circuit implementation
- f130.control: Control file for 130nm testing
- f7nm waveform.png: Screenshot of 7nm simulation
- f32nm waveform.png: Screenshot of 32nm simulation
- f130nm waveform.png: Screenshot of 130nm simulation
- lab4 circuit diagram.pdf: Hand-drawn schematic of the circuit

SIMULATION VECTOR ANALYSIS:
Based on the circuit topology, I identified the following best and worst case vectors:

Best Case Vectors:
1. Rising Output (Fastest): cd term with c:0→1 while d=1
   This activates the cd term through just two transistors in series.
   Vector: a=0, b=0, d=1, c:0→1

2. Falling Output (Fastest): cd term with d:1→0 while c=1
   This breaks the cd term directly, causing a rapid output fall.
   Vector: a=0, b=0, c=1, d:1→0

Worst Case Vectors:
1. Rising Output (Slowest): abc term with a:0→1 while b=c=1
   This requires signal propagation through three transistors in series.
   Vector: b=1, c=1, d=0, a:0→1

2. Falling Output (Slowest): abc term with c:1→0 while a=b=1
   This breaks the abc term through the longest path.
   Vector: a=1, b=1, d=0, c:1→0

The simulation results confirm these vectors produce the expected fastest and slowest transitions.

ENERGY-DELAY PRODUCT CALCULATION:
For each technology node, I calculated the energy-delay product as follows:

For 7nm node:
- Measured delays (from .mt0 file):
  Rising delay: 7.852 ps
  Rise time: 3.299 ps
  Falling delay: 11.07 ps
  Fall time: 4.891 ps
- Total delay (τ) = 7.852 + 3.299 + 11.07 + 4.891 = 27.11 ps
- Power consumption: 3.282 μW
- Energy (e) = 3.282 μW × 400 ps = 1.313 fJ
- eτ = 1.313 fJ × 27.11 ps = 35.60 aJ·ps

For 32nm node:
- Measured delays (from .mt0 file):
  Rising delay: 24.01 ps
  Rise time: 12.55 ps
  Falling delay: 40.21 ps
  Fall time: 17.66 ps
- Total delay (τ) = 24.01 + 12.55 + 40.21 + 17.66 = 94.43 ps
- Power consumption: 18.85 μW
- Energy (e) = 18.85 μW × 400 ps = 7.54 fJ
- eτ = 7.54 fJ × 94.43 ps = 712.00 aJ·ps

For 130nm node:
- Measured delays (from .mt0 file):
  Rising delay: 59.88 ps
  Rise time: 39.84 ps
  Falling delay: 109.90 ps
  Fall time: 54.85 ps
- Total delay (τ) = 59.88 + 39.84 + 109.90 + 54.85 = 264.47 ps
- Power consumption: 350.0 μW
- Energy (e) = 350.0 μW × 400 ps = 140.0 fJ
- eτ = 140.0 fJ × 264.47 ps = 37,025.80 aJ·ps

Comparative Analysis:
- The 7nm design has the lowest eτ (35.60 aJ·ps), followed by 32nm (712.00 aJ·ps), with 130nm having the highest eτ (37,025.80 aJ·ps)
- The energy consumption increases dramatically with technology node size, primarily due to higher operating voltages (0.7V for 7nm, 1.0V for 32nm, 1.8V for 130nm)
- Delay times also increase with technology node size, but the ratio is not as dramatic as energy consumption
- The ratio of eτ between 7nm and 130nm is approximately 1:1040, showing the significant efficiency improvements in newer technology nodes

PROBLEMS ENCOUNTERED:
1. Initial issues with duplicate element definitions in the control files, which caused HSPICE to abort simulation
2. Adjusting the transistor sizes to achieve optimal delay characteristics while meeting minimum size requirements
3. Ensuring correct rise/fall times for input signals according to each technology node's requirements (10ps for 7nm, 20ps for 32nm, 40ps for 130nm)
4. Fine-tuning the circuit to match the reference waveforms while maintaining optimal performance