
# Gauss-Seidel Method — Linear Algebra Final Project

## Project Overview

This project implements the Gauss-Seidel iterative method
for solving systems of linear equations using GNU Octave.

The project investigates convergence, numerical accuracy,
tolerance settings, and execution performance.

## Implementation

The main implementation is located in:

`source_code/gauss_seidel.m`

The function accepts a coefficient matrix, right-hand-side
vector, initial guess, tolerance, and maximum iteration count.

It returns:
- Approximate solution
- Number of iterations
- Convergence status

## Experiments

The project includes:
- A convergent 2x2 system
- A convergent 3x3 system
- A convergent 4x4 system
- A divergent 2x2 system
- A comparison of three tolerance settings
- A comparison with Octave's direct solver

## Performance Benchmarks

The 2x2, 3x3, and 4x4 systems are each executed 100 times.

Average execution times are recorded in:

`experiment_data/all_benchmarks.csv`

## Project Structure

- `source_code/` — GNU Octave programs
- `experiment_data/` — Raw CSV results
- `figures/` — Experimental graphs
- `experimental_setup.txt` — Hardware and software details
- `installation_instructions.txt` — Setup and execution guide

## Running the Project

Open GNU Octave and navigate to the `source_code` folder.

Run:

```octave
run_experiments
run_benchmarks
```

## Requirements

- GNU Octave
- No additional third-party Octave packages

## Notes

Gauss-Seidel convergence depends on the properties of the
coefficient matrix. The implementation reports whether the
iteration stopping tolerance was reached.

Execution times may vary depending on the computer.
