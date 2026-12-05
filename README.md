# An Efficient MAC Unit with Low Area Consumption

### Design, Implementation and Comparative Analysis of Vedic, Vedic Square and Wallace Tree MAC Architectures

---

## 1. Project Overview

This project focuses on the design and implementation of three different Multiply-Accumulate (MAC) architectures using Verilog HDL, with an emphasis on hardware area optimization and performance analysis.

The proposed work explores three multiplier architectures: Vedic MAC, Vedic Square MAC and Wallace Tree MAC. Each architecture is implemented, functionally verified, synthesized and evaluated to understand its hardware resource utilization and physical implementation characteristics.

## 2. Architectures Implemented

- **Vedic MAC:** Vedic multiplier-based Multiply-Accumulate architecture.
- **Vedic Square MAC:** Vedic Square multiplier-based MAC architecture.
- **Wallace Tree MAC:** Wallace Tree multiplier-based MAC architecture.

## 3. Key Highlights

- Designed three different MAC architectures using Verilog HDL.
- Implemented Vedic, Vedic Square and Wallace Tree multipliers.
- Integrated multiplier, adder and accumulator units.
- Performed RTL simulation and functional verification.
- Synthesized designs using Cadence Genus.
- Evaluated physical implementation using Cadence Innovus.
- Compared hardware area across three architectures.
- Analyzed RTL schematics and final physical layouts.

---

## 4. Project Architecture

The project explores three different multiplier-based MAC architectures to evaluate their hardware implementation characteristics.

### Project Documentation

**Architecture Diagrams**

[View Architecture Diagrams](Architecture/README.md)

**RTL Schematics and Final Physical Layouts**

[View Physical Design Documentation](Physical_Design/README.md)

---

## 5. Design Specifications

| Parameter | Specification |
|---|---|
| Project | Multiply-Accumulate Unit |
| Multiplier Width | 16-bit |
| Product Width | 32-bit |
| Accumulator Width | 32-bit |
| Architectures | Vedic, Vedic Square, Wallace Tree |
| HDL | Verilog |
| Technology Node | 45nm CMOS |
| Synthesis Tool | Cadence Genus |
| Physical Design Tool | Cadence Innovus |
| Simulation Tool | Icarus Verilog |
| Waveform Viewer | GTKWave |

---

## 6. RTL Design and Verification

All three MAC architectures were implemented using Verilog HDL.

The RTL implementation includes:
- Multiplier modules
- Adder modules
- Accumulator modules
- Top-level MAC integration

The functional behavior of the architectures was verified using simulation testbenches.

**[View Verilog Source Code](Verilog/README.md)**

**[View Testbench Documentation](Testbench/README.md)**

---

## 7. Simulation Results

Functional verification was performed using Icarus Verilog, and simulation waveforms were analyzed using GTKWave.

The simulation results include:
- Vedic MAC terminal outputs and waveforms.
- Vedic Square MAC terminal outputs and waveforms.
- Wallace Tree MAC terminal outputs and waveforms.

These results demonstrate the functional behavior of the multiplication and accumulation operations.

**[View Simulation Results and Waveforms](Simulation_Results/README.md)**

---

## 8. Physical Design Implementation

The three MAC architectures were evaluated using Cadence Innovus.

The physical design documentation includes:

- RTL schematics of all three architectures.
- Vedic MAC final physical layout.
- Vedic Square MAC final physical layout.
- Wallace Tree MAC final physical layout.
- Cell placement and routing representations.

**[View Physical Design and Final Layouts](Physical_Design/README.md)**

---

## 9. Synthesis Area Comparison

The three MAC architectures were synthesized using Cadence Genus with a 45nm CMOS technology library.

### Area Comparison Table

| Parameters | Vedic MAC | Wallace Tree MAC | Vedic Square MAC |
|---|---:|---:|---:|
| Cell Count | 1107 | 1257 | 454 |
| Cell Area | 2524.302 | 2728.476 | 1250.352 |
| Total Area | 2524.302 | 2728.476 | 1250.352 |

### Key Findings

- Vedic Square MAC achieves the lowest cell area.
- Vedic MAC demonstrates lower area consumption than Wallace Tree MAC.
- Vedic Square MAC achieves approximately **50.47% area reduction** compared with Vedic MAC.
- Vedic Square MAC achieves approximately **54.18% area reduction** compared with Wallace Tree MAC.

### Synthesis Reports

Detailed synthesis reports for each architecture:

1. [Vedic MAC – Synthesis Reports](Synthesis_Reports/Vedic_MAC/README.md)
2. [Vedic Square MAC – Synthesis Reports](Synthesis_Reports/Vedic_Square_MAC/README.md)
3. [Wallace Tree MAC – Synthesis Reports](Synthesis_Reports/Wallace_Tree_MAC/README.md)

---

## 10. Project Objectives

- Design efficient MAC architectures.
- Explore different multiplier architectures.
- Optimize hardware area consumption.
- Verify functional correctness through simulation.
- Perform ASIC synthesis and physical implementation.
- Compare hardware implementation results.

---

## 11. Tools and Technologies

| Tool / Technology | Application |
|---|---|
| Verilog HDL | RTL Design |
| Icarus Verilog | Functional Simulation |
| GTKWave | Waveform Analysis |
| Cadence Genus | RTL Synthesis |
| Cadence Innovus | Physical Design |
| 45nm CMOS | Technology Library |

---

## 12. Project Conclusion

Three different Multiply-Accumulate architectures were successfully designed, implemented and evaluated using Verilog HDL.

Based on the synthesis area reports, the Vedic Square MAC achieved the lowest cell area of **1250.352**, compared with 2524.302 for Vedic MAC and 2728.476 for Wallace Tree MAC.

The results demonstrate the impact of multiplier architecture selection on hardware area consumption.

This project provided practical experience in RTL design, arithmetic circuit implementation, functional verification, ASIC synthesis, and physical design using industry-standard Cadence tools.

---
