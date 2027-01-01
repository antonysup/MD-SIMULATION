

# Equilibration

## Overview

The equilibration stage was performed using **NAMD** to allow the dengue NS1–papain system to stabilise after the heating stage.

During heating, the system's temperature was gradually increased to the target temperature of 300 K. Equilibration allows the system to adjust to these conditions and approach a stable state before beginning the production molecular dynamics simulation.

During this stage, the system is maintained under the selected simulation conditions while its structural and energetic properties are monitored.

## Input Files

The equilibration stage requires the following files:

- `ionized.psf` – molecular structure and connectivity information.
- `heat.coor` – final atomic coordinates obtained from the heating stage.
- `heat.vel` – atomic velocities obtained at the end of heating.
- `heat.xsc` – extended system information from the heating stage, including periodic cell information.
- CHARMM force-field topology and parameter files required by NAMD.
- `equil.conf` – NAMD configuration file containing the equilibration instructions and simulation parameters.

## NAMD Configuration

The equilibration configuration file contains the settings required to continue the simulation under the target conditions.

The following entries need to be updated according to the prepared protein system:

- **Structure file:** specify the correct `ionized.psf` filename.
- **Coordinate file:** specify the final heating coordinate file (`heat.coor`).
- **Velocity file:** specify `heat.vel`.
- **Extended system file:** specify `heat.xsc`.
- **Periodic cell origin:** update `cellOrigin` according to the prepared system.
- **Periodic cell basis vectors:** update `cellBasisVector1`, `cellBasisVector2` and `cellBasisVector3` according to the periodic simulation cell.
- **Ewald electrostatics:** check the electrostatic settings and periodic boundary parameters to ensure they match the system.

The remaining simulation parameters can generally be retained if they are suitable for the system and the intended equilibration protocol.

## Simulation Duration

The total simulation time depends on the timestep and the number of simulation steps.

**Simulation time = Timestep × Number of steps**

For example, if the timestep is 1 fs and the number of steps is 1,000,000:

```text
1 fs × 1,000,000 = 1,000,000 fs
                         = 1,000 ps
                         = 1 ns
```

Thus, a simulation of 1,000,000 steps with a 1 fs timestep corresponds to **1 ns of equilibration**.

The actual duration should be determined from the `timestep` and `numsteps` values specified in the equilibration configuration file.

## Running the Equilibration Simulation

The equilibration simulation was executed through the Windows Command Prompt.

1. Open Command Prompt.
2. Navigate to the equilibration directory containing the configuration file and required input files.
3. Execute NAMD using the following command:

```cmd
namd2 +p8 equil.conf > equil.log
```

Here:

- `namd2` refers to the NAMD executable.
- `+p8` specifies the use of 8 processor threads.
- `equil.conf` is the equilibration configuration file.
- `equil.log` stores the simulation output and progress information.

If NAMD is not added to the system PATH, provide the full path to the NAMD executable.

## Output Files

The equilibration stage generates files such as:

- `equil.log` – log containing simulation progress, temperature, energy and other simulation information.
- `equil.coor` – final atomic coordinates after equilibration.
- `equil.vel` – final atomic velocities.
- `equil.xsc` – extended system information, including periodic cell information.
- `equil.dcd` – trajectory containing the recorded atomic coordinates, if DCD output is enabled.

The final coordinate, velocity and extended-system files are used as inputs for the subsequent **production molecular dynamics simulation**.


