# Lab 05 — Inductance and Magnetic Sensing

## Overview
The available Lab 05 source is a 15-page course response/work document rather than a conventional polished group report. It records derivations, simulator questions, design calculations, and responses about coil inductance, magnetic sensing, and a bonus wireless-charging coil activity.

## Topics documented
- **Module 0 — Coil inductance:** magnetic flux versus flux linkage; why ideal long-solenoid inductance scales with the square of turn count; derivation using Ampère's law, flux linkage, and stored magnetic energy; comparison with the supplied `sim_coil.m` simulator.
- **Module 1 — Inductive sensing:** effect of a finite steel cylinder on coil inductance; geometry trade-offs; sensitivity and sensing-zone width; and an LC-oscillator approach to detecting parts.
- **Limitations discussed:** short-coil fringing fields, part spacing and sampling-rate constraints, and the inability of the magnetostatic MATLAB simulator to capture AC eddy-current effects in aluminum.
- **Bonus wireless-charging activity:** coil design calculations and a reported physical test using a wireless charger and LED.

## Selected reported design values
The document describes an optimized sensing coil with a 9 mm radius, 6 mm length, and 30 turns, reporting 129.5% sensitivity and a 33.1 mm sensing-zone width. Its wireless-charging section records a 15 mm radius, 14 turns, 10.298 µH, 686.86 nF, and 3.52 V for the listed coil design/test case.

These values are transcribed from the available course document and should be read in that context, not as independently verified measurements.

## Included source
- [Lab 05 course document](Lab5%20EGRE%20309.pdf)

## Reproducibility and provenance
The document refers to `sim_coil.m` and contains responses and design calculations, but the standalone MATLAB simulator, helper files, raw measurement records, and complete experimental setup documentation are not included here. No missing source code or test data has been recreated.
