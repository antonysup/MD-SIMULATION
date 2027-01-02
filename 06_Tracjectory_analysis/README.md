

# Trajectory Analysis

## Overview

Trajectory analysis was performed using **Visual Molecular Dynamics (VMD)** to study the structural behaviour of the dengue NS1–papain complex during the production molecular dynamics simulation.

The production trajectory was initially divided into multiple DCD files due to the segmented nature of the simulation. These trajectory files were first combined and processed to obtain a single recentered trajectory. This trajectory was subsequently used to calculate:

- Root Mean Square Deviation (RMSD)
- Radius of Gyration (Rg)
- Root Mean Square Fluctuation (RMSF)
- Solvent Accessible Surface Area (SASA)

All structural calculations were performed using VMD. Excel was used to plot the resulting numerical data.

## 1. Joining and Recentering Production Trajectories

The production simulation generated multiple DCD trajectory files. These were combined into a single trajectory using VMD.

### Procedure

1. Open VMD.
2. Change the working directory to the location containing the trajectory files.
3. Load the corresponding PSF file.
4. Load the first DCD trajectory file.
5. Browse and load the remaining DCD files into the same molecule.
6. Navigate to:

   `Extensions → Analysis → RMSD Trajectory Tools`

7. In the dialogue box, ensure that the protein selection is selected and click **Align** to align the trajectory frames.
8. Open the VMD Tk Console and execute the following command:

```tcl
pbc wrap -centersel "protein" -center com -compound residue -all
```

This command wraps the trajectory using the protein centre of mass as the reference centre, keeping residues together while applying periodic boundary corrections.

9. Write the processed trajectory into a new DCD file using:

```tcl
animate write dcd production_recentered.dcd
```

This writes the processed trajectory frames into a single DCD file.

The resulting recentered trajectory can then be used for further analyses, including RMSD, RMSF, radius of gyration, SASA and molecular visualization.

## 2. Root Mean Square Deviation (RMSD)

RMSD was calculated using the RMSD Trajectory Tools available in VMD.

### Procedure

1. Open VMD.
2. Load the corresponding PSF file.
3. Load the combined and recentered production DCD trajectory.
4. Navigate to:

   `Extensions → Analysis → RMSD Trajectory Tools`

5. Select **Align** to align the trajectory frames against the reference structure.
6. Under the selection settings, use the `noh` modifier to exclude hydrogen atoms and select the protein heavy atoms.
7. Click **Save** to save the aligned trajectory if required.
8. Click **Calculate RMSD** to calculate the RMSD values across the trajectory.

The resulting RMSD data are saved in a `.dat` file.

### Plotting

The generated data file can be opened in Microsoft Excel.

The frame number represents the position of each saved frame in the trajectory. To convert frame numbers into simulation time, multiply the frame number by the time interval between consecutive saved frames.

For example, if the trajectory contains one frame every 100 ps, the corresponding time values can be assigned at 100 ps intervals.

Plot simulation time on the X-axis and RMSD on the Y-axis to obtain the RMSD profile.

## 3. Radius of Gyration (Rg)

The radius of gyration was calculated using a Tcl script in VMD.

Rg provides information about the overall compactness of the protein structure throughout the simulation.

### Tcl Script

The following script was used:

```tcl
set outfile [open rgyr.txt w]
set nf [molinfo top get numframes]
set all [atomselect top "not water"]

for {set i 0} {$i<$nf} {incr i} {
    $all frame $i
    set Rg [measure rgyr $all]
    puts $outfile "$i,$Rg"
}

close $outfile
```

### Explanation of Commands

| Command | Function |
|---|---|
| `set outfile [open rgyr.txt w]` | Creates or opens the output file in write mode. |
| `set nf [molinfo top get numframes]` | Retrieves the total number of trajectory frames. |
| `set all [atomselect top "not water"]` | Selects all atoms except water molecules. |
| `for {set i 0} {$i<$nf} {incr i}` | Loops through every trajectory frame. |
| `$all frame $i` | Sets the selected atoms to the current frame. |
| `set Rg [measure rgyr $all]` | Calculates the radius of gyration for the selected atoms. |
| `puts $outfile "$i,$Rg"` | Writes the frame number and calculated Rg into the output file. |
| `close $outfile` | Closes the output file after completing the calculation. |

### Running the Script

1. Open VMD.
2. Load the PSF file.
3. Load the recentered production trajectory.
4. Open the Tk Console.
5. Execute the script using:

```tcl
source rgscript.tcl
```

Here, `rgscript.tcl` is the name of the Tcl script.

After execution, `rgyr.txt` will be generated containing the radius of gyration values for each trajectory frame.

Open the file in Excel, convert frame numbers into simulation time using the appropriate frame interval, and plot the Rg values against simulation time.

## 4. Root Mean Square Fluctuation (RMSF)

RMSF was calculated using a Tcl script in VMD to investigate the flexibility of individual residues throughout the production simulation.

Unlike RMSD, which measures overall structural deviation, RMSF measures the average positional fluctuation of individual atoms around their average positions.

### Tcl Script

```tcl
set out_file [open RMSF.dat w]
set sel [atomselect top "name CA"]
puts $out_file [measure rmsf $sel first 0 last 999 step 1]
close $out_file
```

### Explanation of Commands

| Command | Function |
|---|---|
| `set out_file [open RMSF.dat w]` | Creates the output file in write mode. |
| `set sel [atomselect top "name CA"]` | Selects the Cα atoms of the protein. |
| `measure rmsf $sel first 0 last 999 step 1` | Calculates RMSF for the selected atoms across frames 0–999. |
| `close $out_file` | Closes the output file. |

### Running the Script

1. Open VMD.
2. Load the corresponding PSF file.
3. Load the recentered production trajectory.
4. Open the Tk Console.
5. Execute:

```tcl
source rmsfscript.tcl
```

The script generates `RMSF.dat`, containing the RMSF values for the selected Cα atoms.

Open the resulting file in Excel and plot the RMSF values against the corresponding residue numbers.

Higher RMSF values indicate regions with greater positional flexibility, while lower values indicate relatively restricted movement.

## 5. Solvent Accessible Surface Area (SASA)

SASA was calculated using the `measure sasa` command in VMD.

It represents the surface area of the protein accessible to solvent molecules and helps investigate changes in protein surface exposure during the simulation.

### Tcl Script

```tcl
set outfile [open sasa.dat w]

set sel [atomselect top "protein"]

set n [molinfo top get numframes]

for {set i 0} {$i < $n} {incr i} {

    $sel frame $i

    set sasa [measure sasa 1.4 $sel]

    puts $outfile "$i $sasa"
}

close $outfile
```

### Explanation of Commands

| Command | Function |
|---|---|
| `set outfile [open sasa.dat w]` | Creates the output file in write mode. |
| `set sel [atomselect top "protein"]` | Selects all protein atoms. |
| `set n [molinfo top get numframes]` | Retrieves the total number of trajectory frames. |
| `for {set i 0} {$i < $n} {incr i}` | Loops through all trajectory frames. |
| `$sel frame $i` | Sets the protein selection to the current frame. |
| `measure sasa 1.4 $sel` | Calculates SASA using a solvent probe radius of 1.4 Å. |
| `puts $outfile "$i $sasa"` | Writes the frame number and SASA value to the output file. |
| `close $outfile` | Closes the output file after the calculation. |

### Running the Script

1. Open VMD.
2. Load the corresponding PSF file.
3. Load the recentered production trajectory.
4. Open the Tk Console.
5. Execute:

```tcl
source sasascript.tcl
```

The script generates `sasa.dat`, containing the SASA values for each trajectory frame.

Open the file in Excel, convert the frame numbers into simulation time using the appropriate frame interval, and plot SASA against simulation time.

## 6. Results and Interpretation

## 1. Root Mean Square Deviation (RMSD)

![RMSD Plot](plots/RMSD.png)

RMSD was calculated to investigate the overall structural deviation of the protein complex relative to the reference structure.

### Interpretation

- The RMSD profile shows an initial increase, indicating considerable structural rearrangement during the early part of the simulation.
- The trajectory subsequently exhibits fluctuations within a relatively elevated range.
- A noticeable decrease is observed during the later part of the simulation, followed by a comparatively stable region.

These observations suggest that the NS1–papain complex undergoes conformational rearrangements throughout the simulation, with periods of comparatively stable structural behaviour.

## 2. Root Mean Square Fluctuation (RMSF)

![RMSF Plot](plots/RMSF.png)

RMSF was calculated to investigate the positional flexibility of individual Cα atoms across the production trajectory.

### Interpretation

- Most regions exhibit relatively low fluctuations.
- Several pronounced peaks indicate regions with considerably higher positional flexibility.
- The initial region also exhibits elevated fluctuations compared with much of the remaining structure.

This indicates that the structural flexibility is not uniformly distributed throughout the complex. Certain regions exhibit greater mobility, potentially corresponding to flexible loops, terminal regions or other mobile structural segments.

## 3. Radius of Gyration (Rg)

![Radius of Gyration Plot](plots/Radius_of_Gyration.png)

The radius of gyration was calculated to investigate changes in the overall compactness of the protein complex throughout the simulation.

### Interpretation

- The Rg profile initially increases, indicating a change in the spatial distribution of atoms.
- Higher values are observed during the earlier and middle portions of the trajectory.
- A gradual decreasing trend is observed during the later part of the simulation.

This suggests that the complex undergoes changes in its overall compactness, with a tendency towards a more compact conformation during the later part of the simulated trajectory.

## 4. Solvent Accessible Surface Area (SASA)

![SASA Plot](plots/SASA.png)

SASA was calculated using a solvent probe radius of 1.4 Å to investigate changes in the surface area accessible to solvent molecules.

### Interpretation

- SASA exhibits fluctuations throughout the production simulation.
- Several regions show increased solvent-accessible surface area, while other regions exhibit lower values.
- Towards the end of the trajectory, SASA shows a general decrease compared with some of the earlier higher values.

These changes suggest variations in the solvent exposure of the protein complex during the simulation. The decreasing trend may be associated with conformational rearrangements and changes in the accessibility of protein surfaces to solvent.

## Overall Interpretation

The four structural parameters provide complementary information regarding the conformational behaviour of the dengue NS1–papain complex.

The RMSD profile indicates substantial structural rearrangement during the simulation, while RMSF highlights regions exhibiting different levels of positional flexibility.

The radius of gyration suggests changes in the overall compactness of the complex, with a decreasing trend towards the later part of the trajectory. Similarly, the SASA profile indicates variations in solvent exposure throughout the simulation.

Collectively, these observations suggest that the NS1–papain complex undergoes conformational rearrangements accompanied by changes in local flexibility, structural compactness and solvent accessibility during the production molecular dynamics simulation.

These parameters provide an initial structural assessment of the simulated complex. Additional analyses would be required to establish the persistence of specific protein–protein interactions and their functional significance.




