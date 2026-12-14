class fa_test extends uvm_test;

  `uvm_component_utils(fa_test)

  fa_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    env = fa_env::type_id::create("env", this);
  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);

    `uvm_info("ELAB", "End of elaboration completed", UVM_LOW)

    uvm_top.print_topology();
  endfunction

  function void final_phase(uvm_phase phase);
    super.final_phase(phase);

    `uvm_info("FINAL", "Simulation finished", UVM_LOW)
  endfunction

  task run_phase(uvm_phase phase);
    fa_sequence seq;
    phase.raise_objection(this);
    seq = fa_sequence::type_id::create("seq");
    seq.start(env.agent.seqr);
    repeat(3) @(posedge env.agent.drvr.vif.clk); // let the monitor catch the last item
    phase.drop_objection(this);
  endtask
endclass
