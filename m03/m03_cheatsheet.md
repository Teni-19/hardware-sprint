# **M03 Days 4-7 Cheatsheet**

## Sequential vs Combitational
* Sequential adds memory, output now depends on what happened before
* Registers use flip flops to store multi bit values
* As already established in previous exercises the counter is an example of a sequential circuiut because it depends on its previous value
* Now with clocked blocks, must use `<=` instead of `=`

## Shift Registers in Verilog
* Shift registes simply carry their values onto the next flip flop
* `areset` resets the shift register back to zero
* `load` will load a shift register with data but wont shift it
* `ena` shifts all content right 

## Joining, Shifting & Rotating Bits
* Can use the `{}` aka the concatenation operator to jon bits together which is applicable for entering new bits or full adders1. 
* Often used for joining bits together, shifting in a new bit, or imitating a rotate by moving certain bits
