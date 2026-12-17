class dffmonitor extends uvm_monitor;
  `uvm_component_utils(dffmonitor)
  virtual d_ff vif;
  uvm_analysis_port #(sequenceitem) mon_ap;
  
  function new(string name="dffmonitor",uvm_component parent);
    super.new(name,parent);
    mon_ap=new("mon_ap",this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db #(virtual d_ff):: get(this,"","vif",vif))begin
      `uvm_fatal("MONITOR","INTERFACE NOT FOUND")
    end
  endfunction
  
  task run_phase(uvm_phase phase);
    sequenceitem seq;
    forever begin
      seq=sequenceitem::type_id::create("seq");
      @(posedge vif.clk);
      seq.rst=vif.rst;
      seq.d=vif.d;
      #1;
      seq.q=vif.q;
      mon_ap.write(seq);
    end
  endtask
endclass
       
