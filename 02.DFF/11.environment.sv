class dffenv extends uvm_env;
  `uvm_component_utils(dffenv)
  dffagent agent;
  dffscoreboard scb;
  dffcoverage cvg;
  
  function new(string name="dffenv",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent=dffagent::type_id::create("agent",this);
    scb=dffscoreboard::type_id::create("scb",this);
    cvg=dffcoverage::type_id::create("cvg",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agent.dmon.mon_ap.connect(scb.scb_export);
    agent.dmon.mon_ap.connect(cvg.analysis_export);
    
  endfunction
endclass
