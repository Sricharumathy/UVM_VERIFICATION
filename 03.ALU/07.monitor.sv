class alu_monitor extends uvm_monitor;
  `uvm_component_utils(alu_monitor)
  virtual alu_intf vif;
  uvm_analysis_port #(transaction) mon_ap;
  
  function new(string name="alu_monitor",uvm_component parent=null);
    super.new(name,parent);
    mon_ap=new("mon_ap",this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db #(virtual alu_intf)::get(this,"","vif",vif))
      `uvm_fatal("MONITOR","INTERFACE NOT FOUND");
  endfunction
  
  task run_phase(uvm_phase phase);
    transaction tx;
    forever begin
      @(posedge vif.clk);
      #1;
      tx=transaction::type_id::create("tx");
      tx.A=vif.A;
      tx.B=vif.B;
      tx.opcode=vif.opcode;
      tx.result=vif.result;
      tx.C=vif.C;
      tx.V=vif.V;
      tx.Z=vif.Z;
      tx.N=vif.N;
      mon_ap.write(tx);
    end
  endtask
endclass

  
  
  
