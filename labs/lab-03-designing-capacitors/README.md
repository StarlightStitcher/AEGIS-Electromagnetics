# Lab 03 — Designing Capacitors

## Overview
This group investigation designed a capacitor for a frequency-selective LC circuit with a target resonance of 5.22 GHz and a nominal inductance of 1 nH.

## Modules and methods
- **Module 0 — COMSOL capacitor simulation:** calculated the target capacitance from the LC resonance relationship and investigated capacitor geometry and dielectric materials in COMSOL.
- **Module 1 — MATLAB design and CircuitLab testing:** used MATLAB to evaluate candidate geometries and capacitance values, then assessed the selected circuit's frequency response in CircuitLab.
- The report discusses parallel-plate capacitance, dielectric properties, and the relationship between geometry and capacitance.

## Reported design and circuit results
- Target capacitance at 5.22 GHz: approximately **0.9296 pF**.
- Reported CircuitLab corner frequency: approximately **5.1822 GHz**, a 0.73% difference from the 5.22 GHz target.
- Reported measured bandwidth: approximately **40.5236 MHz**, compared with the 40 MHz target (1.30% difference).

These are the values reported in the submitted coursework and are not independent re-measurements.

## Included source
- [Submitted group report, including MATLAB code appendices and result figures](Lab3%20-%20Group%20Report%20-%20EGRE%20309-1.pdf)

## Provenance and reproducibility
The report lists Sophia Nguyen, Andrea Mrkaja, and Regina Velazquez Hernandez as authors. COMSOL, MATLAB, and CircuitLab are described, but native project files and standalone MATLAB source files are not currently included. The PDF preserves the supplied report and its embedded code/figures.
