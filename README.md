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

---

## 3. Key Highlights

- Designed three different MAC architectures using Verilog HDL.
- Implemented Vedic, Vedic Square and Wallace Tree multipliers.
- Integrated multiplier, adder and accumulator units.
- Performed RTL simulation and functional verification.
- Synthesized designs using Cadence Genus.
- Evaluated physical implementation using Cadence Innovus.
- Compared hardware area across three architectures.

---

## 4. Architecture Diagrams

The block diagrams illustrate the architecture and data flow of the proposed MAC designs.

**[View Architecture Diagrams](Architecture/README.md)**

---

## 5. RTL Schematics & Final Physical Layouts

This section covers the RTL schematics and final physical layouts of all three MAC architectures, implemented using Cadence tools.

**[View RTL Schematics & Final Layouts](Physical_Design/README.md)**

---

## 6. Design Specifications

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

## 7. RTL Design and Verification

All three MAC architectures were implemented using Verilog HDL.

The RTL implementation includes:
- Multiplier modules
- Adder modules
- Accumulator modules
- Top-level MAC integration

The functional behavior of the architectures was verified using simulation testbenches.

---

## 8. Simulation Outputs & Waveforms

Functional verification was performed using Icarus Verilog, and simulation waveforms were analyzed using GTKWave.

The simulation documentation includes:
- Vedic MAC terminal output and waveform.
- Vedic Square MAC terminal output and waveform.
- Wallace Tree MAC terminal output and waveform.

**[View Simulation Outputs & Waveforms](Simulation_Results/README.md)**

---

## 9. Synthesis Area Comparison

The three MAC architectures were synthesized using Cadence Genus with a 45nm CMOS technology library.

### Area Comparison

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

### Detailed Synthesis Reports

- [Vedic MAC Reports](Synthesis_Reports/Vedic_MAC/README.md)
- [Vedic Square MAC Reports](Synthesis_Reports/Vedic_Square_MAC/README.md)
- [Wallace Tree MAC Reports](Synthesis_Reports/Wallace_Tree_MAC/README.md)

---

## 10. Tools and Technologies

| Tool / Technology | Application |
|---|---|
| Verilog HDL | RTL Design |
| Icarus Verilog | Functional Simulation |
| GTKWave | Waveform Analysis |
| Cadence Genus | RTL Synthesis |
| Cadence Innovus | Physical Design |
| 45nm CMOS | Technology Library |

---

## 11. Project Objectives

- Design efficient MAC architectures.
- Explore different multiplier architectures.
- Optimize hardware area consumption.
- Verify functional correctness through simulation.
- Perform ASIC synthesis and physical implementation.
- Compare hardware implementation results.

---

## 12. Project Conclusion

Three different Multiply-Accumulate architectures were successfully designed, implemented and evaluated using Verilog HDL.

Based on the synthesis area reports, the Vedic Square MAC achieved the lowest cell area of **1250.352**, compared with 2524.302 for Vedic MAC and 2728.476 for Wallace Tree MAC.

The results demonstrate the impact of multiplier architecture selection on hardware area consumption.

This project provided practical experience in RTL design, arithmetic circuit implementation, functional verification, ASIC synthesis, and physical design using industry-standard Cadence tools.

---

## 13. Skills Gained

- RTL Design using Verilog HDL
- Digital Arithmetic Circuit Design
- Multiplier Architecture Design
- Functional Verification
- ASIC Synthesis
- Timing Analysis
- Physical Design and Layout Analysis
- Hardware Area Optimization

---

## 14. Author

**Valle Navadeep**

Electronics and Communication Engineering

Interested in VLSI Design, RTL Design, Digital Systems and ASIC Implementation.

---

**Project Domain:** VLSI Design | Digital System Design | ASIC Design | Verilog HDL
