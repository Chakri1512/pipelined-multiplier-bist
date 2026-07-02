Assignment: Lab 6 — Async Delay-Insensitive Pipelines

------------------------------------------------------------
1. Pipeline Performance Summary
------------------------------------------------------------

| Pipeline Name       | Forward Latency (ps) | Backward Latency (ps) | Max Cycle Time (ps) | Buffering Depth |
|---------------------|----------------------|-----------------------|---------------------|-----------------|
| pipeline_bm         | 8000                 | 12000                 | 10000               | 2               |
| pipeline_c          | 8000                 | 32000                 | 10000               | 4               |
| pipeline_mixed      | 8000                 | 12000                 | 10000               | 2               |
| pipeline_bm_d3      | 17000                | 41000                 | 16000               | 4               |
| pipeline_c_d3       | 17000                | 12000                 | 16000               | 2               |
| pipeline_mixed_d    | 17000                | 23000                 | 20000               | 2               |

------------------------------------------------------------
2. Testbench Behavior
------------------------------------------------------------

The simulation is driven by a Tcl testbench script: async-testbench.tcl. This script is responsible for:

- Resetting the system using go_l and go_r signals.
- Forward latency measurement by recording the time from the first rising edge of lr to the first rising edge of rr.
- Backward latency measurement from ra↑ to la↑ after go_r is asserted.
- Cycle time measurement by monitoring time intervals between rising edges of lr.
- Buffering depth is determined by how many tokens (lr pulses) can be inserted before stalling occurs, indicating pipeline fullness.

LHS and RHS Role:
- LHS: Acts as the stimulus generator. When go_l is high, it begins issuing requests into the pipeline.
- RHS: Consumes tokens only when go_r is high, simulating backpressure conditions.

These blocks are essential to isolate the pipeline behavior and allow accurate latency/cycle time measurements.

------------------------------------------------------------
3. Analysis of Linear Controller Protocols
------------------------------------------------------------

(a) Why do different protocols produce different results?

Different protocols enforce different timing constraints:
- LC_C is more conservative, waiting for stable input and acknowledgment before proceeding.
- LC_BM allows faster transitions with minimal checks, allowing faster progression in ideal conditions.

Hence, LC_BM tends to have lower backward latency, while LC_C has more robustness but higher buffering requirements.

(b) Similarities and Differences Observed

Similarities:
- All pipelines with the same number of stages and no delay show similar forward latency (~8000 ps).
- Mixed pipelines behave like a blend — not purely LC_BM or LC_C.

Differences:
- Backward latency and buffering depth vary greatly due to protocol constraints. LC_C often requires deeper buffering to maintain throughput.

(c) Effect of Combining Different Protocols in One Pipeline

Combining LC_BM and LC_C in a single pipeline creates asymmetrical flow control, where mismatched stages can become bottlenecks. This leads to unpredictable latency behavior and can impact maximum throughput. Mixed designs inherit the strengths and weaknesses of both, but their performance depends on stage placement and delay.

(d) Effect of Adding Delays in a Pipeline

Delays increase handshake turnaround time, which directly increases forward and backward latency. They also increase the minimum cycle time.

Generalization:
Yes, this behavior generalizes to all asynchronous linear pipelines. Since communication depends on request-acknowledge handshakes, any delay directly slows down data flow.

(e) Comparison to Clocked Pipelines

In a clocked pipeline, a global clock hides individual stage delays as long as the clock period accommodates the worst-case path.

In contrast, asynchronous pipelines dynamically react to local delays — leading to:
- Better average-case performance
- Lower power (no unnecessary clocking)
- But performance drops if delays vary too much

With equivalent delays, asynchronous pipelines can outperform clocked ones under variable loads but may lag behind under fixed high-throughput scenarios.

------------------------------------------------------------
4. Simulation Screenshots
------------------------------------------------------------

| Pipeline         | Screenshot               |
|------------------|--------------------------|
| pipeline_bm      | pipeline_bm.png          |
| pipeline_c       | pipeline_c.png           |
| pipeline_mixed   | pipeline_mixed.png       |
| pipeline_bm_d3   | pipeline_bm_d3.png       |
| pipeline_c_d3    | pipeline_c_d3.png        |
| pipeline_mixed_d | pipeline_mixed_d.png     |

Each simulation snapshot includes buffering depth, latency, and runtime info.

------------------------------------------------------------
5. Verilog Design Details
------------------------------------------------------------

All six pipelines were implemented structurally in one Verilog file (designs.v) as per assignment instructions. Each uses:
- 4 stages with either LC_BM, LC_C, or mixed control
- Optionally inserted delay modules: DELAY_1, DELAY_3, DELAY_5

All signals conform to naming conventions (lr, la, rr, ra) for compatibility with the provided testbench.

------------------------------------------------------------
6. Deliverables
------------------------------------------------------------

- designs.v                : Structural Verilog for all six pipelines
- async-testbench.tcl      : TCL script for latency/cycle/buffer measurement
- Makefile                 : Automation for compilation and simulation
- README.txt               : This document
- Waveforms                : Screenshots from ModelSim transcripts


