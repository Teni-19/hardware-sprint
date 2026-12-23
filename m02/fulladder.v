//Wrote the equations for the full adder using dataflow modeling. The sum is the XOR of the three inputs, and the carry out is the OR of the ANDs of each pair of inputs.
module fulladder( 
    input a, b, cin,
    output cout, sum );
    
    assign sum = a^b^cin;
    assign cout = a&b | a&cin | b&cin;
    
endmodule
