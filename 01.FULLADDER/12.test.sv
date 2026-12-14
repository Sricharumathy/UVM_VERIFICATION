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

  task run_phase(uvm_phase phase);
    fa_sequence seq;
    phase.raise_objection(this);
    seq = fa_sequence::type_id::create("seq");
    seq.start(env.agent.seqr);
    repeat(3) @(posedge env.agent.drvr.vif.clk); // let the monitor catch the last item
    phase.drop_objection(this);
  endtask
endclass
