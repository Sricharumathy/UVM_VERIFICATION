class fa_env extends uvm_env;
  `uvm_component_utils(fa_env)
  fa_agent      agent;
  fa_scoreboard scb;
  fa_coverage cvg;
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = fa_agent::type_id::create("agent", this);
    scb   = fa_scoreboard::type_id::create("scb", this);
    cvg   = fa_coverage::type_id::create("Cg",this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agent.mon.mon_ap.connect(scb.scb_export);
    agent.mon.mon_ap.connect(cvg.analysis_export);
  endfunction
endclass
