# Exercise 01: Divide-by-N Clock Divider

## Problem Statement

Design a clock divider that divides the input clock frequency by N, where N is a parameter. The output should have a **50% duty cycle** for both even and odd values of N.

## Interface

```verilog
module div_by_n #(
    parameter N_DIV = 5
)(
    input  logic clk,
    input  logic rst_n,
    output logic clk_div
);
```

## Requirements

- [x] Parameterized divide ratio (N_DIV)
- [x] Synchronous operation with async active-low reset
- [x] 50% duty cycle for **even** N values
- [x] 50% duty cycle for **odd** N values (requires dual-edge counting)
- [x] Synthesizable design (no dual-edge flip-flops)

## Key Insight: Odd N with 50% Duty Cycle

For odd N (e.g., N=5), you can't achieve 50% duty cycle counting only posedges:
- 5 clock cycles = 5 posedges
- Can't split 5 evenly!

**Solution:** Count both edges → 10 edges per N=5 period → toggle at edge 5.

## Run Simulation

```bash
# From repo root
make run EX=01_div_by_n

# View waveform
make wave EX=01_div_by_n
```

## Variations

1. **"What if I only need even N?"** → Single posedge counter, compare against N/2
2. **"Make it synthesizable"** → Use two separate counters (posedge and negedge triggered)
3. **"Add an enable input"** → Gate the counter increment
4. **"Generate both clk/2 and clk/N"** → Add intermediate tap outputs

## Common Mistakes

- Off-by-one errors in counter wrap condition
- Forgetting `else` after reset condition
- Using dual-edge sensitivity (not synthesizable)
- Not handling reset timing (negedge counter starts first)
