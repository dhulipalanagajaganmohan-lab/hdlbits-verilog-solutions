practise solutions of my hdl bits
# HDLBits Verilog Solutions — FSM & Exam Problems

A collection of clean, synthesizable Verilog RTL solutions for [HDLBits](https://hdlbits.01xz.net/) Finite State Machine (FSM) and Exam practice problems. Each module prioritizes readability, clear state encoding, and standard 3-block FSM coding style (state transition logic, sequential state registers, and output logic).

---

## Repository Contents

### Serial Receiver & Framing FSMs
| Problem | Description | FSM Type |
| :--- | :--- | :--- |
| `fsmserial` | Serial protocol receiver detecting start (`0`), 8 data bits, and stop (`1`) | Moore |
| `fsmserialdata` | Serial receiver extended with an LSB-first shift register datapath (`out_byte`) | Moore |
| `fsmserialdp` | Serial receiver with odd parity checking using the provided `parity` module | Moore |
| `fsmhdlc` | Synchronous HDLC framing detector (`disc`, `flag`, and `err`) | Moore |

### Exam FSM Problems (ECE241 / 2012–2014)
| Problem | Description | Reset Type |
| :--- | :--- | :--- |
| `Exams/ece241 2013 q8` | Overlapping `"101"` sequence detector | Async active-low |
| `Exams/ece241 2014 q5a` | Serial two's complementer (Moore implementation) | Async active-high |
| `Exams/ece241 2014 q5b` | Serial two's complementer (one-hot Mealy implementation) | Async active-high |
| `Exams/2014 q3fsm` | Windowed `w` bit-counter FSM (asserts `z` if `w == 1` twice in 3 cycles) | Sync active-high |
| `Exams/2014 q3bfsm` | 5-state FSM from state-assigned transition table | Sync active-high |
| `Exams/2014 q3c` | Combinational next-state (`Y0`) and output (`z`) logic for `2014 q3bfsm` | Combinational |
| `Exams/m2014 q6b` | Combinational next-state logic for `Y[2]` | Combinational |
| `Exams/m2014 q6c` | One-hot next-state Boolean equations (`Y2`, `Y4`) | Combinational |
| `Exams/m2014 q6` | 6-state Moore FSM implementation | Sync active-high |
| `Exams/2012 q2fsm` | 6-state Moore FSM (inverted input polarity of `m2014 q6`) | Sync active-high |
| `Exams/2012 q2b` | One-hot next-state Boolean equations (`Y1`, `Y3`) | Combinational |
| `Exams/2013 q2afsm` | 3-device non-preemptive bus arbiter (`r[1] > r[2] > r[3]`) | Sync active-low |
| `Exams/2013 q2bfsm` | Multi-stage sequence (`101`) and 2-cycle monitor FSM | Sync active-low |

### Review 2015 Building Blocks
| Problem | Description |
| :--- | :--- |
| `Exams/review2015 count1k` | Synchronous modulo-1000 counter (`0` to `999`) |
| `Exams/review2015 shiftcount` | 4-bit MSB-first shift register and down counter |
| `Exams/review2015 fsmseq` | Moore FSM detecting `"1101"` and latching `start_shifting` |

---

## Design Conventions

* **Language:** Verilog-2001 (`top_module` interface matching HDLBits templates)
* **FSM Architecture:**
  1. Combinational next-state logic using `always @(*)` with `default` fallback
  2. Sequential state flip-flops using non-blocking assignments (`<=`)
  3. Explicit Moore (`state`-only) or Mealy (`state` + input) output assignments
* **One-Hot Problems:** Derived directly as Boolean equations from incoming state transitions so non-one-hot test vectors behave accurately.

---

## How to Run / Verify

1. **HDLBits Web Judge:** Copy any module's Verilog code into the corresponding problem editor on [HDLBits](https://hdlbits.01xz.net/) and click **Submit**.
2. **Local Simulation (Vivado / Icarus Verilog / EDA Playground):**
   ```bash
   iverilog -o sim.out top_module.v tb_top_module.v
   vvp sim.out
