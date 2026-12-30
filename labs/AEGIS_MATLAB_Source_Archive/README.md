# AEGIS MATLAB Source Archive

This archive organizes the MATLAB files supplied for the five EGRE 309 lab investigations. The `.m` source contents are preserved as supplied; filenames have been normalized for clarity and grouped by lab/module. No code was rewritten or silently repaired.

## Contents

- **Lab 1 — Forces Between Charged Objects:** three point-charge visualization variants and one longer script containing vector and Coulomb-force exercises.
- **Lab 2 — Numerical Methods in Electromagnetics:** opposite point-charge visualization, circular-rod Gauss–Seidel solver, analytical validation, square-rod solver, and parallel-plate capacitor solver.
- **Lab 3 — Designing Capacitors:** the earlier combined target-capacitance/design-sweep script and the later capacitor-design script.
- **Lab 4 — Currents and Magnetic Fields:** finite-wire simulator, analytical single-wire field function, plotting helper, mystery-wire exercise, and discrete-line/continuous-sheet comparison functions and driver.

## Important source notes

- Some files are alternate versions rather than exact duplicates. They are retained separately and labeled `v1`/`v2` where appropriate.
- `sim_sheet.m` contains an unresolved `UPDATE HERE` placeholder in the finite-segment distance calculation. It is retained unchanged and should be treated as an incomplete starter/development file, not a ready-to-run simulator.
- `mod0_start.m` calls `my_wire_B.m`, `sim_wires.m`, and `plot_field.m`; keep those files in the same MATLAB folder or add the folder to the MATLAB path.
- `mystery_wires.m` depends on `sim_wires.m`.
- The Lab 4 Module 1 driver uses `my_lines_B.m`, `my_sheet_B.m`, and `plot_field.m`.
- No independent runtime testing was performed as part of this organization pass.

## Provenance

These files were uploaded by the project owner for inclusion in the AEGIS course archive. Original file names are recorded in the manifest below. The scripts are individual course work / starter / helper files as indicated by their comments; the reports remain the source of the group-lab narrative and results.
