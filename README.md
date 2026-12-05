# An Efficient MAC Unit with Low Area Consumption

### Project Overview
Design and implementation of three different Multiply-Accumulate (MAC) architectures using Verilog HDL, focusing on hardware area optimization and performance analysis.

## Architectures Implemented
- Vedic MAC
- Vedic Square MAC
- Wallace Tree MAC
## Key Highlights

- Designed three different MAC architectures using Verilog HDL.
- Implemented Vedic, Vedic Square and Wallace Tree multipliers.
- Integrated multiplier, adder and accumulator units.
- Performed RTL simulation and functional verification.
- Synthesized designs using Cadence Genus.
- Evaluated physical implementation using Cadence Innovus.
- Compared hardware area across three architectures.
## Project Documentation

### 1. Architecture Diagrams
[View Architecture Diagrams](Architecture/README.md)

### 2. RTL Schematics & Final Physical Layouts
[View Physical Design](Physical_Design/README.md)

## Tools & Technologies
- Verilog HDL
- Cadence Genus
- 45nm CMOS Technology
- RTL Design and Verification
- ASIC Synthesis

## Project Objectives
- Design efficient MAC architectures.
- Compare different multiplier architectures.
- Analyze hardware area consumption.
- Evaluate synthesis and physical implementation results.

- ## Synthesis Area Comparison

The three MAC architectures were synthesized using Cadence Genus with a 45nm CMOS technology library.

| Parameters | Vedic MAC | Wallace Tree MAC | Vedic Square MAC |
|---|---:|---:|---:|
| Cell Count | 1107 | 1257 | 454 |
| Cell Area | 2524.302 | 2728.476 | 1250.352 |
| Total Area | 2524.302 | 2728.476 | 1250.352 |

### Key Findings

- Vedic Square MAC achieves the lowest cell area.
- Vedic MAC demonstrates lower area consumption than Wallace Tree MAC.
- Vedic Square MAC achieves approximately 50.47% area reduction compared with Vedic MAC.
- Vedic Square MAC achieves approximately 54.18% area reduction compared with Wallace Tree MAC.

**Conclusion:** Among the three synthesized architectures, Vedic Square MAC demonstrates the lowest hardware area consumption.
