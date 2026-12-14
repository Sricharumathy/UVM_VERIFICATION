`include "uvm_macros.svh"
`include "Interface.sv"
`include "package.sv"

module tb_top;
 import fa_pkg::*;
 import uvm_pkg::*;
 

  bit clk;
  fa_intf intf(clk);

  fulladder dut (
    .a(intf.a),
    .b(intf.b),
    .c(intf.c),
    .sum(intf.sum),
    .carry(intf.carry)
  );

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    uvm_config_db#(virtual fa_intf)::set(null, "*", "vif", intf);
    run_test("fa_test");
  end
endmodule
