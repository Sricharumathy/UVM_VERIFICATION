class fa_coverage extends uvm_subscriber #(transaction);

  `uvm_component_utils(fa_coverage)

  covergroup fa_cg with function sample(
    bit a, bit b, bit c
  );

    cp_a: coverpoint a;
    cp_b: coverpoint b;
    cp_c: coverpoint c;

    inputcross: cross cp_a, cp_b, cp_c;

  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    fa_cg = new();
  endfunction

  function void write(transaction t);

    fa_cg.sample(t.a, t.b, t.c);

  endfunction

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);

    `uvm_info("COVERAGE",
      $sformatf("Functional Coverage = %0.2f%%",
                fa_cg.get_coverage()),
      UVM_LOW)

  endfunction

endclass
