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
- [Organized MATLAB source archive](../AEGIS_MATLAB_Source_Archive.zip) — includes the Module 1 starter script, `part_model.m`, `sweep_part.m`, and `zone_width.m`.

## Reproducibility and provenance
The Module 1 source scripts are preserved in the MATLAB source archive. `mod1_start_Lab5.m` and `sweep_part.m` depend on `sim_coil.m`; the starter script also calls `plot_coil_field.m`. Those Module 0 dependencies are not present in the supplied source archive, so the full workflow is not self-contained. Raw measurement records and complete experimental setup documentation are also unavailable. No missing source code or test data has been recreated.

- [MATLAB source files](../AEGIS_MATLAB_Source_Archive/) — extracted source collection for Lab 05.