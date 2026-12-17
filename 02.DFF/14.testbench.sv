 `include "uvm_macros.svh"
`include "interface.sv"
 import uvm_pkg::*;

`include "package.sv"

module tb;

  import uvm_pkg::*;
  import dff_pkg::*;

  // Interface instance
  d_ff intf();

  // DUT instance
  dff dut(
    .clk(intf.clk),
    .rst(intf.rst),
    .d(intf.d),
    .q(intf.q)
  );

  // Clock generation
  initial begin
    intf.clk = 0;
    forever #5 intf.clk = ~intf.clk;
  end

  // Initial values and UVM start
  initial begin

    intf.rst = 0;
    intf.d = 0;

    // Pass virtual interface to UVM components
    uvm_config_db #(virtual d_ff)::set(
      null,
      "*",
      "vif",
      intf
    );

    run_test("dfftest");

  end

endmodule
