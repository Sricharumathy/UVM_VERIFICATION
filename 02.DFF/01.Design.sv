module dff(input clk,rst,d,output reg q);
  always_ff @(posedge clk) begin
    if(rst)
      q<=0;
    else
      q<=d;
  end
endmodule
