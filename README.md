## Design and Physical Implementation of a 32-bit Low-Power ALU with PPA Optimization

**Project Report**

**Technology:** SKY130HD  
**Design:** 32-bit Combinational ALU  
**Implementation Flow:** Yosys and OpenROAD  
**Team Members:** 1. sukhraj singh 
                  2. uday shankar g
                  3. nisal subaida nissu

**Institution:** corizo

**Date:** December 2026

## Abstract

This project presents the RTL design, functional verification, synthesis, and physical implementation of a 32-bit Arithmetic Logic Unit (ALU). The ALU uses a combined architecture with a shared adder for arithmetic operations and supports arithmetic, logical, shift, and comparison operations. Four status flags—zero, carry, overflow, and negative—are generated.

The design was implemented using Verilog HDL, verified through directed simulation, synthesized using Yosys, and physically implemented using the OpenROAD flow with the SKY130HD standard-cell library.

The final implementation achieved a reported design area of 10,112 µm², a setup worst negative slack (WNS) of +0.99 ns, zero setup violations, and zero reported KLayout DRC violations. The final estimated power was 0.727 mW.

## 1. Objectives

- Design a 32-bit ALU using Verilog HDL.
- Implement arithmetic and logical operations.
- Share the adder hardware between addition and subtraction.
- Generate four status flags.
- Verify functionality using a Verilog testbench.
- Perform technology-mapped synthesis.
- Complete floorplanning, placement, clock-tree stage, global routing, detailed routing, and final layout generation.
- Evaluate area, timing, and estimated power.

## 2. Architecture

The ALU is a purely combinational circuit with no clock or reset input.

**Inputs**
- A: 32-bit operand
- B: 32-bit operand
- opcode: 4-bit operation selector

**Outputs**
- result: 32-bit ALU output
- zero: indicates a zero result
- carry: arithmetic carry/borrow-related status
- overflow: signed arithmetic overflow
- negative: most significant result bit

### Operation table

| Opcode | Operation |
|---|---|
| 0000 | ADD |
| 0001 | SUB |
| 0010 | AND |
| 0011 | OR |
| 0100 | XOR |
| 0101 | NOT A |
| 0110 | Shift left logical |
| 0111 | Shift right logical |
| 1000 | Shift right arithmetic |
| 1001 | Signed less-than |
| 1010 | Unsigned less-than |
| 1011–1111 | Invalid; outputs and flags zero |

### Shared-adder architecture

A shared 32-bit adder performs both addition and subtraction. For subtraction, operand B is inverted and the carry-in is set to one. The resulting adder output is also used to support signed and unsigned comparisons.

The four status flags are:
- Zero: asserted when the result is zero.
- Negative: equal to result[31].
- Carry: derived from the arithmetic carry-out for ADD/SUB.
- Overflow: indicates signed arithmetic overflow for ADD/SUB.

For other valid operations, carry and overflow are cleared.

## 3. Functional Verification

The RTL was simulated using Icarus Verilog.

The testbench exercised 18 directed scenarios:
- 12 operation scenarios covering the opcode cases.
- 6 additional scenarios covering arithmetic flags and special conditions.

The simulation waveform was saved as `sim/alu_wave.vcd`.

**Verification limitation:** The current testbench uses directed stimulus and displays results. It should not be described as exhaustive or as assertion-based automated verification.

## 4. Synthesis

Technology mapping was performed using Yosys and the SKY130HD standard-cell library.

| Synthesis metric | Result |
|---|---:|
| Mapped standard cells | 1,211 |
| Mapped cell area | 8,966.10 µm² |
| Sequential area | 0 µm² |
| Synthesis check problems | 0 |

The design contains no sequential registers, consistent with its combinational architecture.

## 5. Physical Implementation

The design was implemented using the OpenROAD physical-design flow.

The major stages completed were:

1. Synthesis
2. Floorplanning
3. Tap-cell insertion and power distribution network generation
4. Global placement
5. Detailed placement
6. Clock-tree synthesis stage
7. Global routing
8. Detailed routing
9. Filler-cell insertion
10. Final GDS generation
11. KLayout design-rule checking

**Clock-tree clarification:** The CTS stage executed, but no clock nets were found. This is expected because the ALU is combinational and has no physical clock network.

### Timing constraints

The implementation used:
- Virtual clock period: 10 ns
- Input delay: 2 ns
- Output delay: 2 ns
- Output load: 0.05 pF (50 fF)

These are implementation assumptions used for static timing analysis and should be documented as such.

## 6. Final PPA Results

| Metric | Final result |
|---|---:|
| Technology | SKY130HD |
| Final design area | 10,112 µm² |
| Core utilization | 46% |
| Setup WNS | +0.99 ns |
| Setup TNS | 0.00 ns |
| Setup violations | 0 |
| Minimum period reported | 9.01 ns |
| Timing-derived frequency | 110.94 MHz |
| Estimated power | 0.727 mW |
| KLayout DRC count | 0 |

### Critical timing path

The final timing report identified the critical maximum-delay path as:

**Startpoint:** opcode[1]  
**Endpoint:** zero

- Data arrival time: 7.01 ns
- Data required time: 8.00 ns
- Slack: +0.99 ns

The positive slack indicates that the critical setup path meets the specified timing constraint.

The reported 110.94 MHz is a timing-derived estimate under the virtual-clock constraints. It is not a measured silicon operating frequency.

The 0.727 mW power figure is an estimated implementation-flow result, not a measured chip power value.

## 7. Final Deliverables

The final physical implementation files are archived in `physical/final/`.

| File | Description |
|---|---|
| `6_final.v` | Final gate-level Verilog netlist |
| `6_final.gds` | Final layout database |
| `6_final.def` | Final design exchange format |
| `6_final.spef` | Extracted parasitics |
| `6_finish.rpt` | Final timing and implementation report |
| `6_drc.lyrdb` | KLayout DRC report database |
| `6_drc_count.rpt` | DRC count |

The DRC count file reports zero violations.

## 8. Conclusion

A 32-bit combinational ALU using a shared-adder architecture was designed, functionally simulated, synthesized, and physically implemented using the SKY130HD technology platform.

The final implementation achieved a design area of 10,112 µm² and a positive setup slack of 0.99 ns under the defined timing constraints. No setup violations or KLayout DRC violations were reported.

The project demonstrates the RTL-to-GDS implementation process and the evaluation of area, timing, and estimated power using open-source VLSI design tools.

## 9. Future Improvements

- Add automated self-checking and randomized verification.
- Compare the shared-adder implementation against alternative architectures.
- Evaluate area and timing under multiple constraint configurations.
- Perform power analysis with a documented switching-activity file.
- Investigate further area and timing optimization opportunities.

---

**End of Report**
