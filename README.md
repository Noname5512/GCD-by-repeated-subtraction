# GCD-by-repeated-subtraction
A 16-bit Greatest Common Divisor (GCD) implementation in Verilog using **repeated subtraction**, built to practice **Controller–Datapath** FSM design.

## Files
- `controller.v` — 6-state FSM generating control signals (`Lda`, `Ldb`, `sel1`, `sel2`, `selin`, `done`).
- `datapath.v` — 16-bit registers (`PIPO1`), multiplexers (`MUX`), subtractor (`SUB`), and comparator (`CMPR`).
- `GCD_tb.v` — Testbench running `GCD(143, 78)` and dumping `GCD.vcd`.

## Simulation (Icarus Verilog + GTKWave)
```bash
iverilog -o gcd_sim controller.v datapath.v GCD_tb.v
vvp gcd_sim
gtkwave GCD.vcd