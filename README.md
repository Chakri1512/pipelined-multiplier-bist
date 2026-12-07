# ASIC Design of a Pipelined Multiplier with BIST

An end-to-end digital VLSI project built around a **4-stage pipelined signed multiplier** with **Built-In Self-Test (BIST)**, taken from RTL through synthesis, timing/power analysis, and transistor-level characterization. The datapath computes the function **`result = a² − a·b`** on 16-bit signed inputs, and is wrapped with an LFSR pattern generator and a signature analyzer for self-test.

*Advanced VLSI Design course project — University of Utah, ECE. Developed as a sequence of design labs and assembled into a single project.*

## Engineering results at a glance

| Metric | Reported result / scope |
|---|---|
| RTL interface | Two signed 16-bit inputs, signed 32-bit output |
| Arithmetic function | `a² − a·b` |
| Evaluated clock constraint | 0.420 ns (approximately 2.38 GHz) |
| Register-to-register critical path | 0.360 ns (360 ps) |
| Typical-corner worst slack | −0.001 ns (−1 ps); timing not fully closed |
| Fast and slow corners | Hold violations reported |
| Estimated total power | 198.7 µW, activity-based PrimeTime analysis |
| Energy per applied test vector | 9.935 pJ, based on 64 vectors over 3,200 ns |
| Self-test response compaction | Two 16-bit signature analyzers combined into a 32-bit signature |

These are academic synthesis and simulation results, not measured silicon performance. The 2.38 GHz value is a clock target, not a sign-off frequency. The energy result reflects the testbench workload, not continuous full-rate throughput. The timing study uses an ideal clock network.

[Timing and power analysis](03-timing-power-analysis/README.txt) · [Multiplier RTL](01-rtl-pipelined-multiplier/synthesis/mult.v) · [BIST integration](02-bist-lfsr-signature-analysis/synthesis/chip.v) · [Signature validation RTL](02-bist-lfsr-signature-analysis/synthesis/validate.v)

## What's Inside

The project spans the full ASIC flow, organized into phases:

| Phase | Focus | Tools |
|-------|-------|-------|
| **01 — RTL Pipelined Multiplier** | 4-stage pipelined `a² − a·b` datapath in Verilog, verified against a C++ golden model, then synthesized | ModelSim/QuestaSim, Synopsys Design Compiler |
| **02 — BIST (LFSR + Signature Analysis)** | Wraps the multiplier with an LFSR pseudo-random pattern generator and a MISR signature analyzer; retiming and gate-level synthesis with area/power/timing reports | Synopsys Design Compiler |
| **03 — Timing & Power Analysis** | Static Timing Analysis and VCD-based power analysis across PVT corners; energy and energy-delay-product evaluation | Synopsys PrimeTime |
| **04 — Transistor-Level AOI** | HSPICE implementation of `f = abc + cd` (AOI + inverter), best/worst-case vectors, energy-delay product across nodes | HSPICE |
| **05 — Transistor-Level NAND & MIS** | HSPICE 2-input NAND characterization and Multiple-Input Switching (MIS) analysis across nodes | HSPICE |
| **06 — Asynchronous Pipelines** | Structural delay-insensitive pipelines (LC_BM, LC_C, and mixed controllers) with latency/cycle-time measurement | QuestaSim, TCL testbench |

Phases 04 and 05 characterize cells across **130 nm, 32 nm, and 7 nm FinFET** technology nodes.

## Design Highlights

- **Pipelined multiplier:** 4-stage signed datapath (`a²`, `a·b`, subtract, register) with synchronous reset — see `01-rtl-pipelined-multiplier/synthesis/mult.v`.
- **BIST:** LFSR-based pseudorandom pattern generation and test-mode multiplexing, with two 16-bit response compactors (`sa16.v`) combined into a 32-bit signature in `validate.v`. The supplied logic contains a 256-cycle counter and a zero-signature failure check; no measured fault coverage or golden-signature qualification is claimed.
- **Golden-model verification:** C++ reference model used to validate RTL functional correctness.
- **Timing and power characterization:** evaluated a 0.42 ns clock constraint, analyzed a 360 ps register-to-register path, and estimated 198.7 µW from simulation activity; timing violations remain as documented above.
- **Technology scaling:** energy-delay product and power measured across 130 nm → 32 nm → 7 nm, quantifying FinFET efficiency gains.

## Analysis workflow

The timing/power lab documents Makefile targets for VCD generation, PrimeTime timing and power analysis, SDF generation, and corner validation. The repository also preserves Tcl analysis scripts and HSPICE decks. Proprietary tools, licenses and compatible technology libraries are required to rerun the commercial EDA flow. Original lab artifacts are retained for reference.

## Repository Structure

```
pipelined-multiplier-bist/
├── 01-rtl-pipelined-multiplier/      # RTL, golden model, simulation, synthesis
├── 02-bist-lfsr-signature-analysis/  # LFSR + signature analyzer, retiming, synth reports
├── 03-timing-power-analysis/         # PrimeTime STA + power, PVT corners
├── 04-transistor-level-aoi/          # HSPICE AOI (f = abc + cd) across nodes
├── 05-transistor-level-nand-mis/     # HSPICE NAND2 + MIS analysis across nodes
├── 06-async-pipelines/               # Async delay-insensitive pipelines
├── README.md
├── LICENSE
└── .gitignore
```

Each phase folder keeps its original lab README with detailed results, along with source (Verilog / HSPICE decks / TCL scripts), synthesis and analysis reports, and waveform screenshots. Tool-generated simulation databases (compiled `work/` libraries, `.wlf`, HSPICE raw output) are intentionally excluded to keep the repository lightweight.

## Key Source & Result Files

- `01-.../synthesis/mult.v` — pipelined multiplier RTL
- `02-.../synthesis/lfsr16.v`, `sa16.v`, `chip.v` — BIST pattern generator, signature analyzer, integrated chip
- `02-.../synthesis/reports/` — area, power, timing, clock-gating reports
- `03-.../README.txt` — full STA, power, corner, and energy-delay analysis
- `04-.../`, `05-.../` — HSPICE `.sp`/`.control` decks, `.mt0` measurements, and waveforms per node
- `06-.../designs.v`, `async-testbench.tcl` — async pipeline structures and measurement harness

## Technologies

**Languages/Formats:** Verilog, TCL, C++, SPICE
**EDA Tools:** Synopsys Design Compiler, Synopsys PrimeTime, Synopsys HSPICE, Siemens QuestaSim / ModelSim
**Concepts:** pipelining, retiming, BIST (LFSR/MISR), static timing analysis, power analysis (VCD/SPEF), PVT corner analysis, transistor-level design, energy-delay optimization, MIS effects, asynchronous pipelines

## License

Released under the MIT License — see `LICENSE`. Coursework is shared for portfolio/reference; please do not submit it as your own for academic credit.
