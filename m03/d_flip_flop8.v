// 8 bit D Flip Flop with synchronous reset
module d_flip_flop8 (
    input clk,
    input reset,            // Synchronous reset
    input [7:0] d,
    output [7:0] q
);
    
    always @(posedge clk)
        if (reset) begin
            q <= 8'b0;
        end else begin
            q <= d;
        end
endmodule
