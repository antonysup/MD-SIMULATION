

# Heating

## Overview

The heating stage was performed using **NAMD** to gradually increase the temperature of the prepared dengue NS1–papain system from 0 K to the target temperature of **300 K**.

The temperature is increased gradually rather than applying the target temperature immediately. This allows the system to adjust to the increasing thermal energy before proceeding to the equilibration stage.

## Input Files

The heating stage requires the following files:

- `ionized.psf` – molecular structure and connectivity information.
- `min.coor` – final atomic coordinates obtained from the energy minimization stage.
- CHARMM force-field topology and parameter files required by NAMD.
- `heat.conf` – NAMD configuration file containing the heating instructions and simulation parameters.

## NAMD Configuration

The heating configuration file contains the parameters controlling the simulation.

Some important parameters are:

### 1. `numsteps`

Specifies the total number of simulation steps to be performed.

In this simulation:

```tcl
numsteps 300000
```

### 2. `reassignIncr`

Specifies the temperature increment applied during velocity reassignment when temperature reassignment is enabled.

It controls how the target temperature changes between successive reassignment events. The temperature increment and reassignment interval together determine the heating schedule.

### 3. `dcdfreq`

Specifies how frequently atomic coordinates are written to the DCD trajectory file.

In this simulation:

```tcl
dcdfreq 300
```

This means that a trajectory frame is saved after every 300 simulation steps.

## Simulation Duration and Trajectory Frames

The total simulation time is calculated using:

**Simulation time = Timestep × Number of steps**

For this simulation:

- Timestep = 1 fs (0.001 ps)
- Number of steps = 300,000
- Total simulation time = 300 ps

The number of trajectory frames is calculated as:

**Number of frames = Number of steps / DCD frequency**

```text
300000 / 300 = 1000 frames
```

Therefore, the heating trajectory contains approximately **1000 frames**, assuming the DCD output starts after the first interval and continues regularly until the final step.

## Configuring the Simulation

The NAMD configuration file was adjusted according to the prepared system.

The following entries need to be checked or updated:

- Input structure filename (`ionized.psf`).
- Initial coordinate filename (`min.coor`).
- Periodic cell origin (`cellOrigin`).
- Periodic cell basis vectors (`cellBasisVector1`, `cellBasisVector2`, and `cellBasisVector3`).
- Ewald electrostatics settings and associated periodic boundary parameters.

Most other simulation parameters can be retained from the existing configuration, provided they are appropriate for the system and the intended heating protocol.

## Running the Heating Simulation

The heating simulation was executed through the Windows Command Prompt.

1. Open Command Prompt.
2. Navigate to the heating directory containing the configuration and required input files.
3. Execute NAMD using the following command:

```cmd
namd2 +p8 heat.conf > heat.log
```

Here:

- `namd2` refers to the NAMD executable.
- `+p8` specifies the use of 8 processor threads.
- `heat.conf` is the heating configuration file.
- `heat.log` stores the simulation output and progress information.

If NAMD is not added to the system PATH, provide the full path to the executable.

## Output Files

The heating stage generates files such as:

- `heat.log` – log containing simulation progress and energy information.
- `heat.coor` – final atomic coordinates after heating.
- `heat.vel` – final atomic velocities.
- `heat.xsc` – extended system information, including periodic cell information.
- `heat.dcd` – trajectory containing the recorded atomic coordinates during heating.

The final coordinate, velocity and extended-system files are used as inputs for the subsequent **equilibration** stage.


