`timescale 1ns/1ns
module async_dflipflop_test();

  //Inputs initially set as 0 
  reg clk = 0;
  reg d = 0;
  reg areset = 0;
  
  //Outputs set as wires
  wire q;
  
  async_dflipflop dut(.clk(clk), .d(d), .q(q), .areset(areset));
  
  //On for 5 ns, off for 5ns
  always #5 clk = ~clk;
  
  initial begin 
    $dumpfile("dump.vcd");
    $dumpvars;
    
    @(negedge clk);
    d = 1;
    
    $display("Done");
    
    #10;
    
    //Setting asynchronous reset to 1
    areset = 1;
    
    #10
    
    $finish;
  end 
endmodule