// 4-bit decade counter with synchronous reset
module decade_counter (
    input clk,
    input reset,        
    output [3:0] q);
    
    always @(posedge clk)
        if (reset | q >= 9) begin 
        q <= 4'b0;
    end else begin
        q <= q + 1;
    end 
endmodule
