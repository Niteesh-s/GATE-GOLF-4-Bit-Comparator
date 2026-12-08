# GATE GOLF — 4-Bit Unsigned Magnitude Comparator

## Project Overview

This project implements a 4-bit unsigned magnitude comparator using **structural Verilog**.

The comparator accepts two 4-bit inputs, `A[3:0]` and `B[3:0]`, and produces three outputs:

| Output | Meaning |
|---|---|
| `GT` | HIGH when A > B |
| `EQ` | HIGH when A = B |
| `LT` | HIGH when A < B |

For every input pair, exactly one of the three outputs should be HIGH.

## Project Structure

```text
GATE_GOLF/
├── Source_Code/
│   ├── design.sv
│   └── testbench.sv
├── Documentation/
│   └── GATE_GOLF_Comparator_Technical_Report.pdf
├── Screenshots/
│   ├── 01A_Final_Design_Top.png
│   ├── 01B_Final_Design_Bottom.png
│   ├── 02_Testbench.png
│   ├── 03_Simulation_Success.png
│   ├── 04_EPWave_Waveform.png
│   ├── 05_Input_Verification.png
│   ├── 06A_Shared_Logic.png
│   └── 06B_LT_Optimisation.png
└── README.md
```

*Adjust the screenshot filenames above if your saved filenames differ.*

## Tools Used

- Verilog HDL — structural design
- EDA Playground — online simulation environment
- Icarus Verilog — Verilog simulator
- EPWave — waveform viewing

## Design Approach

1. Generate bit-equality signals using XOR followed by NOT.
2. Compare from the most significant bit (MSB) to the least significant bit (LSB).
3. Reuse intermediate equality-prefix signals to reduce duplicated logic.
4. Derive the less-than output using the mutually exclusive comparator outputs:

   `LT = NOT(GT OR EQ)`

## Verification

The testbench checks all possible input combinations:

- A has 16 possible values.
- B has 16 possible values.
- Total combinations: `16 × 16 = 256`.

The recorded simulation output was:

```text
SUCCESS: All 256 tests passed!
```

Example:

| Signal | Value |
|---|---:|
| A | `1010` (10) |
| B | `0110` (6) |
| GT | 1 |
| EQ | 0 |
| LT | 0 |

## Gate Count

| Gate type | Initial design | Optimised design |
|---|---:|---:|
| XOR | 4 | 4 |
| NOT | 12 | 9 |
| AND | 19 | 10 |
| OR | 6 | 4 |
| **Total** | **41** | **27** |

Gate-count reduction:

`((41 - 27) / 41) × 100 = 34.15%`

The reported maximum logic depth is **10 primitive-gate levels**, counting each primitive gate as one level along the longest input-to-output path.

## Running the Simulation

1. Open EDA Playground.
2. Select Icarus Verilog as the simulator.
3. Place the contents of `design.sv` in the design editor.
4. Place the contents of `testbench.sv` in the testbench editor.
5. Run the simulation.
6. Confirm that the output reports `SUCCESS: All 256 tests passed!`.
7. Open EPWave to inspect the generated waveform.

The testbench writes waveform data to `comparator.vcd` using `$dumpfile` and `$dumpvars`.

## Files

- `Source_Code/design.sv` — structural comparator implementation.
- `Source_Code/testbench.sv` — exhaustive testbench.
- `Documentation/GATE_GOLF_Comparator_Technical_Report.pdf` — Boolean derivation, optimisation, gate count and logic-depth report.
- `Screenshots/` — screenshots of source code, simulation and waveform evidence.

## Author

Add your name, registration details (if required by the assignment), department and institution here before submission.
