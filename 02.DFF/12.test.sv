
class dfftest extends uvm_test;

  `uvm_component_utils(dfftest)

  dffenv env;

  function new(string name="dfftest", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = dffenv::type_id::create("env",this);
  endfunction

  task run_phase(uvm_phase phase);
    dffsequence sq;

    phase.raise_objection(this);

    sq = dffsequence::type_id::create("sq");
    sq.start(env.agent.dsqr);

    repeat(3) @(posedge env.agent.ddrvr.vif.clk);

    phase.drop_objection(this);
  endtask

endclass
