<div align="center">

![AEGIS project banner](assets/aegis-banner.png)

# AEGIS
### Applied Electromagnetics & Computational Engineering

**EGRE 309 — Electromagnetics Laboratory Archive**

*Analytical modeling · MATLAB computation · Numerical methods · Simulation · Experimental investigation*

</div>

---

## About

AEGIS is a technical archive of laboratory work completed for **EGRE 309: Introductory Electromagnetic Fields** at Virginia Commonwealth University. It brings together five laboratory investigations spanning electrostatics, numerical field modeling, capacitor design, magnetostatics, inductance, and inductive sensing.

The archive emphasizes the engineering process: deriving and implementing models, comparing analytical and numerical results, visualizing field behavior, evaluating design trade-offs, and documenting experimental observations.

> **Academic scope:** These materials document coursework and laboratory investigations. Results are presented in their original academic context; simulations and calculations should not be interpreted as independently validated engineering products.

## Laboratory sequence

| Lab | Investigation | Core methods and topics |
|---|---|---|
| 01 | [Forces Between Charged Objects](labs/lab-01-forces-between-charged-objects/) | Coulomb's law, point charges, electric fields, charge distributions, superposition, MATLAB and COMSOL |
| 02 | [Numerical Methods in Electromagnetics](labs/lab-02-numerical-methods-in-electromagnetics/) | Laplace's equation, finite-difference methods, Gauss–Seidel iteration, electric potential, field visualization |
| 03 | [Designing Capacitors](labs/lab-03-designing-capacitors/) | LC resonance, capacitance calculations, COMSOL, MATLAB parameter sweeps, CircuitLab frequency response |
| 04 | [Currents and Magnetic Fields](labs/lab-04-currents-and-magnetic-fields/) | Biot–Savart law, magnetic-field superposition, discrete and continuous current distributions, least-squares current identification |
| 05 | [Inductance and Magnetic Sensing](labs/lab-05-inductance-and-magnetic-sensing/) | Magnetic flux linkage, coil inductance, magnetic-core effects, inductive sensing, LC oscillator detection, wireless charging coil experiment |

## Repository organization

```text
AEGIS-Electromagnetics/
├── README.md
├── assets/
│   ├── aegis-banner.png
│   └── README.md
├── labs/
│   ├── lab-01-forces-between-charged-objects/
│   ├── lab-02-numerical-methods-in-electromagnetics/
│   ├── lab-03-designing-capacitors/
│   ├── lab-04-currents-and-magnetic-fields/
│   ├── lab-05-inductance-and-magnetic-sensing/
│   └── AEGIS_MATLAB_Source_Archive/
├── shared/
│   └── README.md
└── docs/
    └── README.md
```

Each lab directory is intended to contain its original report, relevant source code, simulation files or exports where available, figures, and a lab-specific README. Missing source projects or raw data will be identified rather than reconstructed.

## Tools and methods

- **MATLAB:** analytical calculations, numerical solvers, parameter sweeps, data analysis, and visualization.
- **COMSOL Multiphysics:** electrostatic and capacitor modeling where used in the coursework.
- **CircuitLab:** circuit frequency-response analysis for the capacitor-design investigation.
- **Analytical electromagnetics:** Coulomb's law, Biot–Savart law, superposition, Laplace's equation, and inductance relationships.

## Academic context and attribution

The archive includes both individual work and group laboratory reports. Group collaborators and report authors are identified in the original submitted documents. Individual source-code contributions are retained with their available authorship comments; the repository does not imply sole authorship of group deliverables.

The submitted reports are preserved as academic records. Any later clarifications, corrections, or additional analysis will be documented separately rather than silently changing the originals.

## Status

The five laboratory reports have been supplied for this archive. An organized [MATLAB source collection](labs/AEGIS_MATLAB_Source_Archive/) is included under `labs/`, with scripts grouped by investigation and an accompanying README and manifest. Native simulation projects and raw exports are included only where supplied; missing items are not reconstructed.

---

<div align="center">

**AEGIS · EGRE 309 · Virginia Commonwealth University**

</div>
