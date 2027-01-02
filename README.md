

# Molecular Dynamics Simulation of the Dengue NS1–Papain Complex

## Project Overview

This project investigates the structural behaviour and conformational dynamics of a dengue virus NS1–papain protein complex using molecular dynamics (MD) simulations.

The protein complex was prepared and simulated using **Visual Molecular Dynamics (VMD)** and **NAMD**, employing the CHARMM force field. The simulation workflow involved structure preparation, energy minimization, heating, equilibration and production molecular dynamics.

The resulting production trajectory was analysed to investigate the structural behaviour of the complex through Root Mean Square Deviation (RMSD), Root Mean Square Fluctuation (RMSF), Radius of Gyration (Rg) and Solvent Accessible Surface Area (SASA).

## Objectives

- Prepare the NS1–papain protein complex for molecular dynamics simulation.
- Perform energy minimization to reduce unfavourable atomic interactions.
- Gradually increase the system temperature to 300 K.
- Equilibrate the system before production simulation.
- Perform production molecular dynamics to investigate conformational changes.
- Analyse the resulting trajectory using structural parameters such as RMSD, RMSF, Rg and SASA.

## Software and Tools

| Software / Tool | Application |
|---|---|
| VMD | Molecular structure preparation and trajectory analysis |
| NAMD | Molecular dynamics simulations |
| CHARMM Force Field | Molecular force-field parameters |
| Tcl | Automation of trajectory analysis in VMD |
| Microsoft Excel | Plotting and visualisation of analysis data |

## Project Workflow

The simulation was carried out through the following stages:

### 01. Structure Preparation

Preparation of the initial NS1–papain complex for molecular dynamics simulation.

This stage involved:

- Generation of PSF and PDB files using VMD Automatic PSF Builder.
- Solvation of the protein complex using a waterbox.
- Addition of ions to the solvated system.
- Calculation of the system's centre and coordinate boundaries for periodic boundary settings.

### 02. Energy Minimization

Energy minimization was performed using NAMD to reduce unfavourable atomic interactions and local structural strain.

The minimized coordinates were subsequently used as the starting structure for heating.

### 03. Heating

The system temperature was gradually increased from 0 K to the target temperature of 300 K.

This stage allowed the system to adjust to the increasing thermal energy before equilibration.

### 04. Equilibration

The system was equilibrated at the target simulation conditions for approximately 1 ns.

This stage allowed the system to adjust to the simulation environment before the production run.

### 05. Production Molecular Dynamics

Production molecular dynamics was performed to investigate the conformational behaviour of the NS1–papain complex.

The simulation was executed through multiple consecutive segments and the resulting trajectories were subsequently combined.

Although the initial target was 100 ns, approximately 65 ns of production trajectory was obtained due to computational and time limitations.

### 06. Trajectory Analysis

The combined production trajectory was processed and analysed using VMD.

The following structural parameters were calculated:

- **RMSD:** To investigate overall structural deviation throughout the simulation.
- **RMSF:** To identify regions exhibiting greater positional flexibility.
- **Radius of Gyration:** To investigate changes in overall structural compactness.
- **SASA:** To examine changes in solvent-accessible surface area.

Tcl scripts were used to automate the calculation of Rg, RMSF and SASA. The resulting numerical data were plotted using Microsoft Excel.

## Repository Structure

```text
Dengue-NS1-Papain-MD/
│
├── README.md
│
├── 01_Preparation/
│   └── README.md
│
├── 02_Minimization/
│   └── README.md
│
├── 03_Heating/
│   └── README.md
│
├── 04_Equilibration/
│   └── README.md
│
├── 05_Production/
│   └── README.md
│
└── 06_Trajectory_Analysis/
    ├── README.md
    ├── scripts/
    ├── data/
    └── plots/
```

Each directory contains a separate README documenting the procedures, input files, configuration and commands used during the corresponding simulation stage.

## Key Findings

The trajectory analysis revealed:

- Considerable structural rearrangement of the complex during the production simulation, as reflected by the RMSD profile.
- Non-uniform residue-level flexibility, with certain regions exhibiting pronounced fluctuations in the RMSF profile.
- Changes in overall structural compactness, with the radius of gyration showing a decreasing trend towards the later part of the simulation.
- Variations in solvent-accessible surface area, indicating changes in protein surface exposure during the trajectory.

Together, these observations provide insights into the conformational behaviour of the NS1–papain complex during the simulated period.

## Limitations

- The production simulation was initially planned for 100 ns but approximately 65 ns of trajectory was obtained.
- Production was performed in multiple consecutive segments rather than as one uninterrupted run.
- The conclusions are based on the simulated trajectory and the structural parameters analysed; further analysis would be required to establish specific biological or functional implications.

## Acknowledgements

This project was carried out as a computational molecular dynamics study using VMD, NAMD and the CHARMM force field.

