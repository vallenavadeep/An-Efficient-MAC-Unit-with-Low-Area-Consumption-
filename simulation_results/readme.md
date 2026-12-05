# Simulation Results – MAC Architectures

This section presents the functional verification results of three different Multiply-Accumulate (MAC) architectures using Verilog HDL and Icarus Verilog simulation.

The simulation results include terminal outputs and GTKWave waveforms to verify multiplication and accumulation operations.

---

## 01. VEDIC MAC

### Terminal Simulation Output

Displays the simulation results for different input combinations, showing the multiplication and accumulated MAC output.
<img src="mac_vedic_output.jpg" width="750">
![Vedic MAC Output](mac_vedic_output.jpg)

### GTKWave Simulation

The waveform illustrates the input signals (A, B), clock, reset, enable, and 32-bit MAC output during simulation.

![Vedic MAC Waveform](mac_vedic_simulation_wave.jpg)

---

## 02. VEDIC SQUARE MAC

### Terminal Simulation Output

Shows the squaring operation of different input values and their corresponding accumulated MAC outputs.

![Vedic Square MAC Output](mac_vedic_square_output.jpg)

### GTKWave Simulation

Displays the input values, squared results, control signals, and accumulated output through waveform analysis.

![Vedic Square MAC Waveform](mac_vedic_square_simulation_wave.jpg)

---

## 03. WALLACE TREE MAC

### Terminal Simulation Output

Presents the multiplication and accumulation results of the Wallace Tree-based MAC architecture for different input combinations.

![Wallace Tree MAC Output](mac_wall_output.jpg)

### GTKWave Simulation

Illustrates the input signals, control signals, and corresponding 32-bit MAC output during functional verification.

![Wallace Tree MAC Waveform](mac_wall_simulation_wave.jpg)

---

## Simulation Tools

- Verilog HDL
- Icarus Verilog
- GTKWave
- RTL Functional Verification

## Verification Summary

All three architectures were simulated using different input combinations to examine their multiplication and accumulation functionality. The terminal outputs and timing waveforms provide evidence of the functional behavior of each implementation.
