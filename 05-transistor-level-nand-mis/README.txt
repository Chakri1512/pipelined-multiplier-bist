# README for lab 5

## Problems Encountered and Solutions
During this lab, I encountered several challenges:
1. Display scaling issues in CosmosScope where output signals (o0, o1) displayed in mV while input signals displayed in volts
2. Difficulty with the 7nm model files where the "lg" parameter wasn't recognized
3. Simulation errors due to incorrect AD/AS values (initially in 10^-9 range)
4. Issues with measurements not capturing the correct transitions

I resolved these by:
1. Adjusting display settings in CosmosScope to show overlapping waveforms correctly
2. Using explicit length values (L=11n) for 7nm transistors instead of the undefined "lg" parameter
3. Correcting AD/AS values to the 10^-25 range as recommended
4. Fixing the rise/fall delay measurement statements to properly track output transitions

## Scaling Observations
The performance scaling across technology nodes follows general expectations but with interesting deviations. Delay measurements don't decrease linearly with feature size, with the 7nm FinFET technology showing unique characteristics compared to the planar technologies. Power consumption decreases dramatically from 130nm (325.5 μW) to 32nm (83.0 μW) to 7nm (54.8 nW), with the 7nm node showing exceptional power efficiency due to the FinFET architecture.

## Waveform Observations Across Technology Nodes
As devices scale from 130nm to 7nm:
1. Signal transition times become progressively faster
2. The 7nm FinFET technology shows different characteristics compared to planar transistors
3. The output waveforms demonstrate robust rail-to-rail swing across all technologies
4. The MIS effect is visible in all three nodes but manifests differently at each technology node

The key difference between 32nm (planar) and 7nm (FinFET) is that the FinFET architecture provides better control of the channel, resulting in more efficient switching and substantially lower power consumption. The waveforms show that the 7nm technology has less delay variation between MIS and SIS cases compared to the larger nodes.

## MIS Effects Analysis

### Impact on Delay
(a) **MIS impact on delay**: Based on our measurements across the three technology nodes, MIS has a variable effect on delay depending on technology and transition type:
   - For rising output transitions, MIS decreases delay in 130nm (31.0ps vs 52.1ps), 32nm (9.7ps vs 14.9ps), and 7nm (3.6ps vs 5.7ps) nodes
   - For falling output transitions, MIS increases delay in 130nm (48.2ps vs 42.3ps), 32nm (22.5ps vs 19.7ps), and 7nm (9.2ps vs 8.7ps) nodes

(b) **Rising vs Falling delay impact**: The impact of MIS is generally more pronounced on rising output transitions (when inputs fall) for planar transistors (130nm and 32nm), with a delay reduction of approximately 40% in both technologies. For falling output transitions, MIS increases delay by about 14% in both planar technologies. In the 7nm FinFET technology, MIS reduces rising output delay by 37% but has only a minimal impact (6% increase) on falling output delay.

(c) **Circuit-level causes**: 
   - For falling output transitions (when inputs rise): In a NAND gate, both NMOS transistors are in series, so when both inputs rise simultaneously (MIS case), the discharge path requires both transistors to turn on. The internal node between the two NMOS transistors must charge before current can flow through the entire path. This sequential activation creates a bottleneck effect that increases delay compared to the SIS case where one transistor is already fully on.
   
   - For rising output transitions (when inputs fall): In MIS, both PMOS transistors turn off simultaneously, but only one needs to turn off to cut the charging path. Since the PMOS transistors are in parallel, having both switch simultaneously doesn't create the same bottleneck effect as in the NMOS series path. Instead, the simultaneous switching can actually reduce parasitic effects, resulting in faster transitions.

(d) **Rise/Fall slew effects**: The measurements show that MIS affects both rise and fall slew times, but not always in the same way as it affects delays:
   - In the 130nm technology, rise slews are smaller in the MIS case (42.8ps vs 68.5ps), indicating faster transitions, while fall slews are similar between MIS and SIS (48.7ps vs 49.3ps)
   - In the 32nm technology, MIS produces shorter rise slews (13.1ps vs 19.1ps) and slightly shorter fall slews (19.0ps vs 19.6ps)
   - In the 7nm node, rise slews are shorter with MIS (4.6ps vs 6.0ps) but fall slews are similar (6.9ps vs 6.9ps)
   
   The general trend is that MIS improves (reduces) rise slew times more consistently than it affects fall slew times. This is consistent with the delay impact, suggesting that the parallel PMOS structure benefits more from simultaneous switching than the series NMOS structure.

## Technology Node Comparison Table

| Technology | Nominal Rise Delay (ps) | Nominal Fall Delay (ps) | MIS Rise Delay Change (ps) | MIS Fall Delay Change (ps) | Nominal Rise Slew (ps) | Nominal Fall Slew (ps) | MIS Rise Slew Change (ps) | MIS Fall Slew Change (ps) |
|------------|-------------------------|-------------------------|----------------------------|----------------------------|------------------------|------------------------|---------------------------|---------------------------|
| 130nm      | 52.1                    | 42.3                    | -21.1                      | +5.9                       | 68.5                   | 49.3                   | -25.7                     | -0.6                      |
| 32nm       | 14.9                    | 19.7                    | -5.2                       | +2.8                       | 19.1                   | 19.6                   | -6.0                      | -0.6                      |
| 7nm        | 5.7                     | 8.7                     | -2.1                       | +0.5                       | 6.0                    | 6.9                    | -1.4                      | 0.0                       |

## Power Scaling Comparison

| Technology | Measured Power (μW) | Ideal Scaled Power from 130nm (μW) | Ratio (Measured/Ideal) |
|------------|---------------------|-----------------------------------|------------------------|
| 130nm      | 325.5               | 325.5 (baseline)                  | 1.00                   |
| 32nm       | 83.0                | 20.1                              | 4.13                   |
| 7nm        | 0.055               | 1.0                               | 0.06                   |

The measured power consumption demonstrates that the 7nm FinFET technology is extraordinarily power-efficient compared to planar technologies. While the 32nm node consumes more power than ideal scaling would predict (likely due to increased leakage currents), the 7nm node consumes approximately 18× less power than would be predicted by ideal scaling, highlighting the power benefits of FinFET architecture.

# Files for Each Technology Node

The following files have been created and submitted:

## 130nm
- nand2-130nm.sp
- nand2-130nm.control
- nand2-130nm.list (generated by HSPICE)
- nand2-130nm.mt0 (generated by HSPICE)
- nand 130nm waveform.png (screenshot of waveforms)

## 32nm
- nand2-32nm.sp
- nand2-32nm.control
- nand2-32nm.list (generated by HSPICE)
- nand2-32nm.mt0 (generated by HSPICE)
- nand 32nm waveform.png (screenshot of waveforms)

## 7nm
- nand2-7nm.sp
- nand2-7nm.control
- nand2-7nm.list (generated by HSPICE)
- nand2-7nm.mt0 (generated by HSPICE)
- nand 7nm waveform.png (screenshot of waveforms)