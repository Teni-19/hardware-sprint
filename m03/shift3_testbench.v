`timescale 1ns/1ns
module shift4_blockingtestbench();
  reg clk = 0;
  reg d = 0;
  wire q1;
  wire q2;
  wire q3;
  
  shift3_nonblockingtest dut (.clk(clk), .d(d), .q1(q1), .q2(q2), .q3(q3));
  
  always #10 clk = ~clk; //Clock is low for 10ns and high for 10ns
  
  initial begin 
    $dumpfile("dump.vcd");
    $dumpvars; 
    
    //Test: Changing value of d at negative clock edge
    @(negedge clk);
    d = 1;
    
    
    @(negedge clk); //After one rising edge
    d = 0;
    #60; //After 2 periods the d will reach q3
    
    $display("Done");
    $finish;
  end
endmodule