# Verilog Designs

A collection of Verilog HDL designs, organized by category, spanning combinational and sequential digital logic fundamentals through to small complete projects. Every module is paired with its own testbench (`*_tb.v`), so each design can be simulated and verified in isolation.

## Contents

| Folder | Contents |
|---|---|
| `arithmetic models/` | Gate-level and structural adders and subtractors, a ripple-carry adder, and a BCD adder |
| `behavior model/` | Behavioural-style designs (`*behavioural.v`) |
| `data flow modeling/` | Dataflow-style designs (`*dataflow.v`) |
| `operators/` | Multiplexers, demultiplexers, encoders, decoders, a comparator, shift operations, and a mux-based top module |
| `sequential/` | Latches, flip-flops, and shift registers (SIPO, SISO, PISO, PIPO), plus a universal shift register |
| `counters/` | Up-counter, down-counter, and odd-modulus up-counter |
| `dividers/` | Frequency divider circuits |
| `FSM/` | A 1010 sequence detector implemented as both a Mealy and a Moore machine |
| `RAM/` | An 8x8 single-port RAM, plus a FIFO built from cooperating submodules (`module_a.v`, `module_b.v`) |
| `hamming code generator/` | Hamming encoder and decoder with a top-level integration module |
| `elevator/` | A lift (elevator) controller modeled as a finite state machine |

## Purpose

The `arithmetic models`, `behavior model`, `data flow modeling`, and `operators` folders demonstrate the three core Verilog modeling styles — structural, behavioural, and dataflow — applied to the same class of problems, useful for comparing how each style expresses the same logic. The `sequential`, `counters`, `dividers`, and `FSM` folders build up state-holding and clocked logic. `RAM`, `hamming code generator`, and `elevator` are the applied projects that combine these building blocks into complete, testable designs.

## Simulation

Each design's testbench can be run with any standard Verilog simulator, e.g.:

```bash
# Icarus Verilog
iverilog -o sim design.v design_tb.v
vvp sim

# or with a waveform viewer
gtkwave dump.vcd
```

Synthesizable modules can also be dropped into an FPGA toolchain (Vivado, Quartus, or similar) for hardware verification.

## Notes

- `operators/top.v` is a mux-based top module; `operators/shift.v` demonstrates shift operators.
- The FIFO's supporting modules (`module_a.v`, `module_b.v`) live alongside the FIFO design in `RAM/`.
- The Hamming encoder/decoder and the elevator controller are the two designs that don't map to a single modeling-style category — they're kept together as applied projects.
