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
* `=` vs `<=`, the difference between the two is how they are executed
  *  `=` finishes the line before the next one starts
  * `<=` reads right hand first and updates everything all together and is used in clocked blocks

## Creating a Testbench
* A testbench is responsible for declaring the signals, plugging in the design, making the clock, driving the inputs, and recording the results
  * It is responsible for providing fake inputs to tets the circuit which HDL Bits already had pre programmed
* Every input is **reg** and every out put is a **wire**
* Use of `negedge` to change the inputs before the next rising edge where the circuit will usually act on
* `#` means wait, it allows time between when a signal is sent, for example a clock might use this 

### Non-blocking ([code](shift3_nonblockingtest.v))
![Waveform with =>](shift3_nonblocking.png)

### Blocking ([code](shift3_blockingtest.v))
![Waveform with =>](shift3_nonblocking.png)


## Synchronous D-Flip Flop ([code](sync_dflipflop.v))
![Waveform for synchronous d flip flop](sync_dflipflop.png)

## Asynchronous D-Flip Flop ([code](async_dflipflop.v))
![Waveform for asynchronous d flip flop](async_dflipflop.png)



## Things Learned & Mistakes
* Pay attention to clock timing and how certain elements behave with negative and positive clock timing
* Remember that the difference between async and sync is that one acts without the clock and the other acts with it 