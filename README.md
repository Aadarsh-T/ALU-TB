# 8-bit ALU

An 8-bit ALU in SystemVerilog that does add, subtract, logic ops, and a less-than compare, with registered outputs and zero/carry flags. 
Along with self-checking testbench that checks specific edge cases.

## Ports

| Port | Dir | Width | Notes |
|------|-----|-------|-------|
| clk | in | 1 | outputs update on the rising edge |
| nrst | in | 1 | active-low async reset, clears out and both flags |
| in1, in2 | in | 8 | operands |
| sel | in | 3 | opcode |
| out | out | 8 | result |
| zero_flag | out | 1 | 1 when out is 0 |
| carry_flag | out | 1 | bit 8 of the result (carry on add, borrow on sub) |

## Opcodes

| sel | Op | out |
|-----|----|-----|
| 000 | ADD | in1 + in2 |
| 001 | SUB | in1 - in2 |
| 010 | AND | in1 & in2 |
| 011 | OR | in1 \| in2 |
| 100 | XOR | in1 ^ in2 |
| 101 | SLT | 1 if in1 < in2, else 0 |
| 110, 111 | unused | 0 |

carry_flag only means something for ADD and SUB. The other ops leave it at 0.


```

The testbench prints a PASS/FAIL count at the end and dumps the waveform to `alu.vcd`.
