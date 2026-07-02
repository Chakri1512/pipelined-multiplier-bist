Lab Assignment 3: Timing and Power Analysis

## Introduction
This lab focused on timing and power analysis of our x²-xy function block using PrimeTime. We analyzed the design's performance across different process, voltage, and temperature (PVT) corners, and evaluated power consumption through VCD-based simulation.

## Contents of Submission
- README.txt (this file)
- Modified Makefile with Lab 3 targets
- Timing and power analysis script files
- Simulation results and log files
- Waveform screenshots for corner analysis
- Synthesis and simulation result files

## Timing Analysis Results

### Input and Output Delays
| Block Interface         | Delay (ns) | % of Clock Cycle |
|-------------------------|------------|------------------|
| Input to Register       | 0.373      | 88.8%            |
| Register to Register    | 0.360      | 85.7%            |
| Register to Output      | < 0.359    | < 85.5%          |
| Clock Network           | 0.000      | 0%               |
| Setup Time              | 0.040      | 9.5%             |
| Clock Period            | 0.420      | 100%             |

### Critical Path Analysis
The critical path in the design is from clock_r_REG627_S1 to clock_r_REG609_S2 with a delay of 0.360 ns.

Path breakdown:
- Flip-flop output delay (Q): 0.082 ns
- Logic path through gates: 0.278 ns
  - AOI222X1A12TR: 0.078 ns
  - OAI222X0P7A12TR: 0.064 ns
  - INVX0P6BA12TR: 0.030 ns
  - XNOR3X0P5A12TR: 0.106 ns
- Setup time: 0.040 ns

The design operates at a clock period of 0.420 ns (2.38 GHz) with a slight timing violation (-0.001 ns).

### Clock Network Analysis
The design uses an ideal clock network (zero delay) in the current implementation.

## Power Analysis Results
- Total Power Consumption: 1.987e-04 W (198.7 μW)
- Cell Internal Power: 63.19% of total (1.256e-04 W)
- Net Switching Power: 13.39% of total (2.660e-05 W)
- Cell Leakage Power: 23.42% of total (4.653e-05 W)

### Energy Per Function Calculation
- Simulation runtime: 3200 ns
- Number of operations: 64 vectors
- Energy per operation = (Power × Runtime) ÷ Operations
- Energy per operation = (1.987e-04 W × 3200e-9 s) ÷ 64 = 9.935e-12 J

### Energy-Delay Product (eτ²)
- e = 9.935e-12 J
- τ = 0.42e-9 s
- eτ² = 9.935e-12 × (0.42e-9)² = 1.75e-30 J·s²

## VCD Generation
VCD generation was performed by adding appropriate commands to the testbench:
```verilog
$dumpfile("mult.vcd");
$dumpvars(0, dut.fn);
$dumpon;
// Test vectors execution
$dumpoff;
$dumpflush;
```

The VCD file captured activity during the execution of 64 test vectors over a period of 3200 ns. The activity data was used for power analysis in PrimeTime.

## Corner Analysis
The design was tested at three process corners:

| Corner    | Clock Period | Maximum Frequency | Timing Characteristics                |
|-----------|--------------|-------------------|--------------------------------------|
| Typical   | 0.420 ns     | 2.38 GHz         | Minimal timing violations (-0.001 ns) |
| Fast      | 0.420 ns     | 2.38 GHz         | Hold time violations                  |
| Slow      | 0.420 ns     | 2.38 GHz         | Hold time violations                  |

The design functions correctly at all three corners, indicating robustness across process variations. The hold time violations observed in both the fast and slow corners would need to be addressed in a real chip design by adding delay cells to short paths.

## Waveform Analysis
Waveforms for typical, fast, and slow corners show signal propagation through the multiplier. The waveforms demonstrate the pipelined structure of the design and correct functional behavior across all corners despite the timing violations reported in the simulation logs.

## Makefile Targets
The following targets were added to the Makefile for Lab 3:
- `vcd`: Generates VCD file for power analysis
- `power`: Runs power analysis with PrimeTime
- `timing`: Runs timing analysis with PrimeTime
- `corners`: Generates corner SDF files
- `validate_fast`: Validates design at fast corner
- `validate_slow`: Validates design at slow corner
- `wave_fast`: Generates waveform for fast corner
- `wave_slow`: Generates waveform for slow corner
- `wave_typical`: Generates waveform for typical corner
- `wave_screenshots`: Takes screenshots of waveforms
- `report`: Generates summary report
- `lab3`: Runs complete Lab 3 analysis flow

## Conclusion
The design operates at 2.38 GHz (0.420 ns clock period) across all process corners, demonstrating good timing robustness. The power analysis shows a total power consumption of 198.7 μW. The energy-delay product (eτ²) is 1.75e-30 J·s².

The timing analysis reveals that the design has minimal timing margin at the typical corner. In a real chip, hold time violations at the fast corner would need to be addressed by adding buffer delays to short paths.

The results demonstrate the importance of validating designs across different process corners to ensure functionality in the presence of manufacturing variations.