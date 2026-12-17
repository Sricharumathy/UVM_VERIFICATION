class dffagent extends uvm_agent;
  `uvm_component_utils(dffagent)
  dffsequencer dsqr;
  dffdriver ddrvr;
  dffmonitor dmon;

  function new(string name="dffagent",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    dsqr=dffsequencer::type_id::create("dsqr",this);
    ddrvr=dffdriver::type_id::create("ddrvr",this);
    dmon=dffmonitor::type_id::create("dmon",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    ddrvr.seq_item_port.connect(dsqr.seq_item_export);
  endfunction
endclass
  
  
  
    
