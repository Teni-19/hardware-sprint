module divide_by_evens_clock (
    input  logic clk,
    input  logic resetn,
    output logic div2,
    output logic div4,
    output logic div6,
    output logic [3:0] count
);
    

//use !count 
  always @(posedge clk ) begin
    if (resetn) begin
     div2 <= !count[0];
     div4 <= !count[1];
     div6 <= (count <=2) || (count >= 6 && count <=8);
     if (count >= 11)begin
      count <= 4'b0;
     end else begin
     count <= count + 1;
     end
    end else if (resetn == 0)begin
      div2 <= 0;
      div4 <= 0;
      div6 <= 0;
      count <= 4'b0; //Initialize value of the counter at reset
    end  
  end 
endmodule