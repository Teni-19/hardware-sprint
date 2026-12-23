//This solution to the 2 to 1 mux uses a single always block and an if statement to select between the two inputs.
module mux2to1bus_v2( 
    input [99:0] a, b,
    input sel,
    output reg [99:0] out );
    always @(sel) 
        if (sel == 100'b0) begin
          out = a;
        end else begin 
          out = b;
        end
endmodule
