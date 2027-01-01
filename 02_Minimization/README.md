

# Energy Minimization

## Overview

Energy minimization was performed using **NAMD** to remove unfavourable atomic contacts and reduce local strain in the prepared dengue NS1–papain complex.

During minimization, the forces acting on the atoms are calculated from the system's potential-energy function. Atomic positions are then adjusted iteratively in the direction that reduces the potential energy. This process is repeated until the specified minimization criteria or maximum number of minimization steps are reached.

## Input Files

The minimization step requires the following files:

- `ionized.pdb` – coordinates of the solvated and ionized system.
- `ionized.psf` – molecular structure and connectivity information.
- `NS1-PAPAIN-CENTREMINMAX.txt` – text file containing the calculated centre and minimum/maximum coordinates of the water box.
- `min.conf` – NAMD configuration file containing the instructions and parameters for minimization.
- Required CHARMM topology and parameter files.

## NAMD Configuration

The NAMD configuration file contains the settings required to perform energy minimization.

Most of the configuration parameters were retained from the prepared configuration. The main entries that need to be checked or updated for the system include:

- Input PDB and PSF filenames.
- Periodic cell origin (`cellOrigin`).
- Periodic cell basis vectors (`cellBasisVector1`, `cellBasisVector2`, and `cellBasisVector3`), used to define the simulation cell for periodic boundary conditions and long-range electrostatic calculations.

The centre and minimum/maximum coordinates were calculated in VMD using:

```tcl
set everyone [atomselect top all]
measure center $everyone
measure minmax $everyone
```

The calculated values were:

**Cell centre:**

```text
-22.073482513427734 -1.4659653902053833 -29.883974075317383
```

**Minimum coordinates:**

```text
-63.05099868774414 -39.27299880981445 -68.6520004272461
```

**Maximum coordinates:**

```text
19.128000259399414 36.45600128173828 8.727999687194824
```

These measurements were used to determine the periodic simulation cell settings in the NAMD configuration.

## Running Energy Minimization

Energy minimization was executed through the Windows Command Prompt.

1. Open Command Prompt.
2. Navigate to the minimization directory containing the required input files and configuration file.
3. Run NAMD using the following command:

```cmd
namd2 +p8 min.conf > min.log
```

Here, `+p8` specifies the use of 8 processor threads, while `min.conf` is the NAMD configuration file. The output is redirected to `min.log`.

If NAMD is not added to the system PATH, use the full path to the NAMD executable instead.

## Output Files

The minimization produces output files including:

- `min.log` – log containing the minimization progress and energy information.
- `min.coor` – coordinates of the atoms at the end of minimization.
- `min.vel` – atomic velocities, if written by the configuration.
- `min.xsc` – extended system information, if written by the configuration.
- `min.dcd` – trajectory of the minimization, if trajectory output is enabled.

The final minimized coordinate file (`min.coor`) is used as the starting coordinate input for the subsequent **heating** stage.


