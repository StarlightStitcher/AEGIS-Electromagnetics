# Lab 02 — Numerical Methods in Electromagnetics

## Overview
This group report applies finite-difference methods to electrostatic potential problems and uses numerical solutions to visualize electric fields for several geometries.

## Modules and methods
- **Module 0 — Point-charge electric field:** builds on the point-charge calculations from Lab 01 and develops the numerical field workflow.
- **Module 1 — Circular conducting rods:** solves for potential around a circular conductor and compares the numerical result with an analytical reference.
- **Module 2 — Square conductors and parallel-plate capacitors:** applies the numerical method to non-circular conductor geometries and a parallel-plate configuration.
- The report explains the relationship between electric potential and electric field, Laplace's equation in charge-free regions, finite-difference discretization, and iterative Gauss–Seidel updates.

## Reported numerical result
For the circular-conductor solution, the report gives a 101 × 101 grid and convergence after 3,225 iterations. The final maximum potential change was approximately 9.9977 × 10⁻⁷ V, meeting the stated 10⁻⁶ V tolerance.

## Included source
- [Submitted group report, including MATLAB code appendices](Lab2%20-%20Group%20Report%20-%20EGRE%20309-3.pdf)

## Provenance and reproducibility
The report lists Sophia Nguyen, Andrea Mrkaja, and Regina Velazquez Hernandez as authors. Code is reproduced in the submitted PDF, but separate runnable MATLAB files and helper dependencies are not currently included. The report's embedded code should not be treated as a complete standalone project until those dependencies are recovered.

- [MATLAB source files](../AEGIS_MATLAB_Source_Archive/) — extracted source collection for Lab 02.