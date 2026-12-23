# **M02 CheatSheet (Day 3-5)**

## Types of Modeling
*  There are 3 different ways to write the code, diiffering on how one choose to model them
* **Behavioral Modeling:** Modeling based off how the circuit is supposed to act using `if-else` and `case`
* **Dataflow Modeling:** Modeling by writing out the equations, using AND, OR, NOT, etc
* **Gatelevel Modeling** Each individual operation is written as a gate, for example, `and a1(w1, A, B)`, this is a wire named a1, which will have its result outputted on w1 which is A & B

## Assign vs Always 
* **assign:** Allows one equation per output 
* **always @(*):** Reruns when input changes and allows the user to use `if-else` and `case`
  * Every output must have a value on each path or the circuit will remember the old value and become a latch unintentionally 
  * Also comes with missing *default* and *else*

## Formatting of bits
* `'b0` makes all bits 0, 
* `'b1` makes first bit 1, 0001
* `4'b1111` or `{4{1'b1}}` makes all the bits 1 
* `4'b1010` allows for a unique sequence of bits, this will output `1010`

# Mistakes I made
* Using `assign` within an always statement, simply write what the output shoudld, ex: `out = a`
* Remember that both procedural statemenets **MUST** use `always@(*)`
* Remembering the equations for Full adder involves `xor` and `and`