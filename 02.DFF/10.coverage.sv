class dffcoverage extends uvm_subscriber #(sequenceitem);
  `uvm_component_utils(dffcoverage)
  bit rst, d, q;
  covergroup dff_cg;
    cp1: coverpoint rst {
      bins rst_inactive = {0};
      bins rst_active   = {1};
    }
    cp2: coverpoint d {
      bins d_ones  = {1};
      bins d_zeros = {0};
    }
    input_cross: cross cp1, cp2;
  endgroup

  function new(string name = "dffcoverage",
               uvm_component parent = null);
    super.new(name, parent);
    dff_cg = new();
  endfunction

  function void write(sequenceitem t);
    rst = t.rst;
    d   = t.d;
    q   = t.q;
    dff_cg.sample();
  endfunction

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("COVERAGE",
              $sformatf("rst=%0b d=%0b q=%0b coverage=%0.2f%%",
                        rst, d, q, dff_cg.get_coverage()),
              UVM_MEDIUM)
  endfunction

endclass
