class alu_agent extends uvm_agent;
  `uvm_component_utils(alu_agent)
  alu_sequencer seqr;
  alu_driver drvr;
  alu_monitor monr;
  
  function new(string name="alu_sequencer",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    seqr=alu_sequencer::type_id::create("seqr",this);
    drvr=alu_driver::type_id::create("drvr",this);
    monr=alu_monitor::type_id::create("monr",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    drvr.seq_item_port.connect(seqr.seq_item_export);
  endfunction
  
endclass
