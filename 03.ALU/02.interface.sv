interface alu_intf(input bit clk);
  logic [31:0]A,B;
  logic [3:0] opcode;
  logic [31:0] result;
  logic C,V,Z,N;
endinterface
