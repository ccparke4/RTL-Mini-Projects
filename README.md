# SystemVerilog Practice Repository

A structured environment for practicing RTL design and verification, for personal reference and practice.

## Quick Start

```bash
# List available exercises
make list

# Run a specific exercise
make run EX=01_div_by_n

# View waveforms
make wave EX=01_div_by_n

# Create a new exercise
make new NAME=02_my_design
```



## Repository Structure

```
sv-practice/
├── Makefile              # Root commands
├── common.mk             # Shared simulation rules
├── exercises/
│   ├── 01_div_by_n/      # Each exercise is self-contained
│   │   ├── rtl/          # Design files
│   │   ├── tb/           # Testbench
│   │   ├── Makefile      # Just includes common.mk
│   │   └── README.md     # Problem description
│   └── template/         # Copy for new exercises
├── lib/                  # Reusable components
└── build/                # All outputs (gitignored)
```

## Usage

### Running Simulations

```bash
# Default simulator (Icarus Verilog - fast)
make run EX=01_div_by_n

# Use Vivado xsim instead
make run EX=01_div_by_n SIM=vivado
```

### Creating New Exercises

```bash
make new NAME=03_fifo
cd exercises/03_fifo
# Edit rtl/design.sv and tb/design_tb.sv
```

### Workflow

1. `make new NAME=XX_problem_name`
2. Edit `rtl/` and `tb/` files
3. `make run EX=XX_problem_name`
4. `make wave EX=XX_problem_name` to debug
5. Iterate!

## Exercise Categories

### Sequential Logic
- [ ] 01_div_by_n - Clock divider with 50% duty cycle


### FSMs


### FIFOs & Memory


### Interfaces


### Arithmetic

