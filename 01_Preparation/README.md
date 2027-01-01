# System Preparation

This directory contains the preparation workflow for the NS1–papain protein complex prior to molecular dynamics simulation. The system was prepared using **Visual Molecular Dynamics (VMD)** and the CHARMM force field.

The preparation involved four major steps: PDB-PSF generation, waterbox solvation, ionization and determination of the system coordinates and periodic boundary dimensions.

## 1. PDB-PSF Generation

The initial protein complex structure in PDB format was converted into a PDB-PSF pair using the **Automatic PSF Builder** plugin available in VMD.

### Procedure

1. Load the protein complex PDB file into VMD.
2. Navigate to `Extensions → Modeling → Automatic PSF Builder`.
3. Remove the existing topology files and load the required CHARMM topology file.
4. Use the `Load`, `Guess and Split` options to identify and process the molecular structure.
5. Create and apply the appropriate chains.
6. Generate the PSF topology file and corresponding PDB structure.

The generated PSF file was subsequently loaded into VMD, followed by loading its corresponding PDB file as the coordinate information.

**Output:** PDB-PSF pair representing the protein complex.

## 2. Waterbox Solvation

To simulate an aqueous cellular environment, the protein complex was embedded in an explicit waterbox using the **Solvate** plugin in VMD.

### Procedure

1. Load the generated PDB-PSF pair into VMD.
2. Open the VMD Tk Console.
3. Load the Solvate package:

```tcl
package require solvate
```

4. Execute the following command:

```tcl
solvate psffilename pdbfilename -t 5 -o outputfilename
```

Here:
- `psffilename` represents the input PSF topology file.
- `pdbfilename` represents the corresponding PDB coordinate file.
- `-t 5` specifies a 5 Å waterbox padding around the solute.
- `-o` specifies the output filename.

**Output:** Solvated protein complex with corresponding PDB and PSF files.

## 3. Ionization

The solvated system was subsequently ionized using the **Autoionize** plugin in VMD.

### Procedure

1. Load the solvated PDB-PSF pair into VMD.
2. Navigate to `Extensions → Modeling → Add Ions`.
3. Use the Autoionize option to introduce ions into the solvated system.
4. Generate the ionized PDB and PSF files.

The resulting ionized system was used as the starting structure for subsequent energy minimization and molecular dynamics simulation.

**Output:** Ionized and solvated protein complex with corresponding PDB and PSF files.

## 4. Determination of System Coordinates and Periodic Boundary Dimensions

The coordinates of the prepared system and its spatial boundaries were determined to obtain the information required for periodic boundary conditions (PBC) in NAMD.

### Procedure

1. Load the final ionized PDB-PSF pair into VMD.
2. Open the Tk Console.
3. Select all atoms in the system:

```tcl
set everyone [atomselect top all]
```

4. Calculate the geometric centre of the system:

```tcl
measure center $everyone
```

5. Determine the minimum and maximum coordinates along the X, Y and Z axes:

```tcl
measure minmax $everyone
```

The calculated centre and minimum/maximum coordinate values were used to determine the system's spatial dimensions and periodic boundary information for the subsequent NAMD simulation setup.

## Software and Tools

- **VMD:** Molecular structure preparation, visualization and system processing.
- **Automatic PSF Builder:** Generation of PSF topology and corresponding structure files.
- **Solvate:** Explicit waterbox generation.
- **Autoionize:** Addition of ions to the solvated system.
- **CHARMM Force Field:** Molecular topology and parameter definitions.

## Final Output

The final output of the preparation workflow was an ionized, solvated NS1–papain protein complex consisting of:

- PDB coordinate file.
- PSF topology file.
- Associated force field topology and parameter files.

These files served as the initial inputs for energy minimization, heating, equilibration and production molecular dynamics simulations using NAMD.
