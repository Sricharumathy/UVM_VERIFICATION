class fa_monitor extends uvm_monitor;
  `uvm_component_utils(fa_monitor)
  virtual fa_intf vif;
  uvm_analysis_port#(transaction) mon_ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    mon_ap = new("mon_ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual fa_intf)::get(this, "", "vif", vif))
      `uvm_fatal("MONITOR", "INTERFACE NOT FOUND")
  endfunction

  task run_phase(uvm_phase phase);
    transaction tx;
    forever begin
      @(posedge vif.clk);
      #1; // let DUT outputs settle after driven inputs
      tx = transaction::type_id::create("tx");
      tx.a     = vif.a;
      tx.b     = vif.b;
      tx.c     = vif.c;
      tx.sum   = vif.sum;
      tx.carry = vif.carry;
      mon_ap.write(tx);
    end
  endtask
endclass
