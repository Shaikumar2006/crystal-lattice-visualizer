# crystal-lattice-visualizer

This MATLAB program allows users to visualize the 7 basic crystal unit cell structures (cubic, FCC, BCC, tetragonal, orthorhombic, hexagonal, monoclinic, triclinic) in 3D.

## What the Code Does

- Prompts the user to select which crystal system to visualize from a menu.
- Based on the selection, generates the lattice parameters and the atomic basis for that crystal system.
- Calculates atomic coordinates using appropriate transformation for each crystal type.
- Plots the unit cell in a 3D MATLAB figure using `plot3`, showing the arrangement of atoms in space.

## How it Works

1. The main script (`crystal_lattice_visualizer.m`) uses a menu for user selection.
2. For each crystal, it defines lattice vectors and basis positions:
    - Cubic: Simple cubic lattice
    - FCC: Face centered cubic lattice (4 atoms per unit cell)
    - BCC: Body centered cubic lattice (2 atoms per unit cell)
    - Tetragonal, Orthorhombic, Hexagonal, Monoclinic, Triclinic: With geometry as per their lattice parameters
3. Atomic positions are computed in a loop spanning the defined lattice points and basis sites.
4. The code calls a plotting function to render a 3D scatter plot of atom positions within one or more unit cells.
5. Optionally, code could export coordinates in XYZ format for use elsewhere.

## Example Usage

In MATLAB, run:
```matlab
crystal_lattice_visualizer
```
Then select a crystal structure from the menu to display its 3D visualization.

---

Feel free to modify the code to add more features such as lattice parameter customization, motif addition, or exporting to other file formats. Contributions welcome!
