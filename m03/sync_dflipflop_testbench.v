`timescale 1ns/1ns
module sync_dflipflop_test();

  //Inputs initially set as 0 
  reg clk = 0;
  reg d = 0;
  reg reset = 0;
  
  //Outputs set as wires
  wire q;
  
  sync_dflipflop dut(.clk(clk), .d(d), .q(q), .reset(reset));
  
  //On for 5 ns, off for 5ns
  always #5 clk = ~clk;
  
  initial begin 
    $dumpfile("dump.vcd");
    $dumpvars;
    
    @(negedge clk);
    d = 1;
    
    $display("Done");
    
    #10;
    
    @(negedge clk)
    reset = 1;
    
    #10
    
    $finish;
  end 
endmodule