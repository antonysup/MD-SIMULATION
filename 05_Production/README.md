

# Production Molecular Dynamics Simulation

## Overview

The production stage is the main molecular dynamics simulation performed using **NAMD** after the heating and equilibration stages.

At this stage, the dengue NS1–papain complex is simulated under the established conditions to study its structural behaviour and stability over time.

The system continues from the final state obtained during equilibration, maintaining the required simulation parameters and periodic boundary conditions.

## Input Files

The production stage requires the following files:

- `ionized.psf` – molecular structure and connectivity information.
- `equil.coor` – final atomic coordinates obtained from equilibration.
- `equil.vel` – final atomic velocities obtained from equilibration.
- `equil.xsc` – extended system information, including periodic cell information.
- CHARMM force-field topology and parameter files required by NAMD.
- `prod.conf` – NAMD configuration file containing the production simulation settings.

## NAMD Configuration

The production configuration file contains the parameters required to perform the molecular dynamics simulation.

The following entries need to be checked and updated according to the prepared protein system:

- **Structure file:** specify the correct `ionized.psf` filename.
- **Coordinate file:** specify `equil.coor`.
- **Velocity file:** specify `equil.vel`.
- **Extended system file:** specify `equil.xsc`.
- **Periodic cell origin:** update `cellOrigin` according to the simulation system.
- **Periodic cell basis vectors:** update `cellBasisVector1`, `cellBasisVector2` and `cellBasisVector3` according to the periodic simulation cell.
- **Particle Mesh Ewald (PME):** configure the PME electrostatics settings appropriately for the periodic simulation system.

Most other parameters can be retained from the existing configuration if they are suitable for the system and the intended production simulation.

## Running the Production Simulation

The production simulation was executed through the Windows Command Prompt.

1. Open Command Prompt.
2. Navigate to the production directory containing the configuration file and required input files.
3. Execute NAMD using the following command:

```cmd
namd2 +p8 prod.conf > prod.log
```

Here:

- `namd2` refers to the NAMD executable.
- `+p8` specifies the use of 8 processor threads.
- `prod.conf` is the production configuration file.
- `prod.log` stores the simulation output and progress information.

If NAMD is not added to the system PATH, provide the full path to the NAMD executable.

## Production Trajectory and Simulation Continuation

The production simulation was carried out through multiple consecutive simulation segments. The resulting trajectory files were subsequently combined to obtain a continuous trajectory for further analysis.

The combined trajectory was used to investigate the structural behaviour of the NS1–papain complex.

Although the initial simulation plan was to perform a 100 ns production run, the simulation was completed for approximately **65 ns** due to computational and time limitations.

## Output Files

The production stage generates files such as:

- `prod.log` – log containing simulation progress, energy information and other simulation parameters.
- `prod.dcd` – trajectory containing atomic coordinates recorded during the production simulation.
- `prod.coor` – final atomic coordinates.
- `prod.vel` – final atomic velocities.
- `prod.xsc` – extended system information, including periodic cell information.

The DCD trajectory files from the production segments were combined and prepared for subsequent analysis.

