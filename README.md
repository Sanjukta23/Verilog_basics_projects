# Verilog Designs

Verilog HDL designs with testbenches, organized by category. Each module sits with its `_tb` testbench.

## Folders
| Folder | Contents |
|--------|----------|
| `arithmetic models/` | Gate/structural adders & subtractors, ripple-carry adder, BCD adder |
| `behavior model/` | Behavioural-style designs (`*behavioural.v`) |
| `data flow modeling/` | Dataflow-style designs (`*dataflow.v`) |
| `operators/` | Mux, demux, encoders, decoders, comparator, shift, mux-top |
| `sequential/` | Latches, flip-flops, shift registers (SIPO/SISO/PISO/PIPO), universal register |
| `counters/` | Up / down / odd up-counters |
| `dividers/` | Frequency dividers |
| `FSM/` | 1010 sequence detector (Mealy & Moore) |
| `ram/` | RAM (8x8, single-port) and FIFO |
| `projects/` | Hamming encoder/decoder + top; lift (elevator) controller |

## Notes
- `top.v` is a mux-based top; `shift.v` demos shift operators — both in `operators/`.
- FIFO's `module_a.v` / `module_b.v` are kept with the FIFO in `ram/`.
- `projects/` holds the two designs (Hamming, lift controller) that don't map to the categories above.
