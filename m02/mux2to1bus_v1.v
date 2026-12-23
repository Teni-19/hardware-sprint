//This solution to the 2 to 1 mux uses a single assign statement and a ternary operator to select between the two inputs.
module mux2to1bus_v1( 
    input [99:0] a, b,
    input sel,
    output [99:0] out );
    assign out = (sel == 100'b0 ? a : b);
endmodule
