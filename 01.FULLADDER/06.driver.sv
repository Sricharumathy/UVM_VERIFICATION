class fa_driver extends uvm_driver#(transaction);
  virtual fa_intf vif;
  `uvm_component_utils(fa_driver)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual fa_intf)::get(this, "", "vif", vif))
      `uvm_fatal("DRIVER", "INTERFACE NOT FOUND")
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      @(posedge vif.clk);
      vif.a <= req.a;
      vif.b <= req.b;
      vif.c <= req.c;
      seq_item_port.item_done();
    end
  endtask
endclass
