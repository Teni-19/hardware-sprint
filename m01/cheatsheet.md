# Verilog Cheat Sheet (M01)

## Module and Ports
* Modules are roughly the same as functions in other programming languages 
* Different type of ports exist such as input, output, or inout (bi-directional)
* Vector singals can be defined as inout [7:0] where 7 is the MSB
* Verilog uses similar operators to C but keep note of which are bitwise and which are logical

## Numbers and Literals
* 4'b1010 is a statement that means a 4 bit number defined as 1010 

## Wires vs Reg
* Both are known as types of drivers/signals
* Reg can output and store data
* Wires simply connect two points, we use *assign*
* Regs are assigned their values within procedural blocks
* Clocked assignments will use <= as an assignment as opposed to =


## Conditional and Cases
* Use of if-else, case, while, for, repeat
* All cases need to be covered for if-else and case
* Note that *begin* and *end* are used as opposed to brackets that appear in programming languages like C

## Assign vs Always
* Any line that is marked with always will always run if at least one of the conditions is fulfilled
* Combitational modeled with always and assign, sequential only uses always


## Mistakes made and concepts reviewed
* Review of synchronous and asynchronous components
* Read over the basic signal types and conditional statements that can be used
* Learned the implementation of always @() and where it can be used