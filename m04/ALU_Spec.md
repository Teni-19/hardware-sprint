 # ALU Documentation

## ALU Spec
### This module will be focused on the creation of an ALU that will be performing 8 operations using 3 bit op codes on 2 8 bit numbers *A* & *B*
* The values of the two signed  8 bit numbers in binary are as follows
  * a\[7:0] = `01101100`, its decimal equivalent is 108
  * b\[7:0] = `00111010`, its decimal equivalent is 58

### Op Code and Operations
* The op code for this ALU will be a 3 bit number which will allow the ALU to perform 8 different operations

|Opcode|Op|Result / Behavior|
|-|-|-|
| `000` | `AND` | `a & b` |
| `001` | `OR` | `a \| b` |
| `010` | `XOR` | `a ^ b` |
| `011` | `ADD` | `a + b` |
| `100` | `SUB` | `a - b` |
| `101` | `SLL` | `a << b[2:0]`|
| `110` | `SLT` | `(a < b) ? 8'd1 : 8'd0` |
| `111` | `SRA` | `a >>> b[2:0]` |

### Structure of the ALU
* To create the different opertations the ALU will use `case` statements
* The zero flag checks for if the output is `00000000`, overflow and carry are warnings that the output is wrong 
  * Carry: Wrong as unsigned, if unsigned didn't fit
  * Overflow: Wrong as signed, if signed didn't fit
  * Both are only applicable to ADD & SUB operations and are 0 to all other operations
* SLT and SRA operations treat the numberd as signed


![ALU Block Diagram](alu_block.drawio.png)

### FPGA Planning
* On the FPGA I will use `sw[15]` to `sw[8]` to represent the 8 bits of A, and `sw[7]` to `sw[0]` for the 8 bits of  B
  * `btn[0]` will be used to increment a counter clocked by `clk` and will switch through the different operations for the ALU
  * `btn[1]` will be used as the reset to return the first operation
  * `DISP1` will be used to show the current number of the operation 
  * `DISP2` will be to show the hexadecimal result 
  * `led[0] to led[2]` will be used to show the flags 