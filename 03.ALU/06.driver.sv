class alu_driver extends uvm_driver #(transaction);
  virtual alu_intf vif;
  `uvm_component_utils(alu_driver)
  
  function new(string name="alu_driver",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db #(virtual alu_intf)::get(this,"","vif",vif))
      `uvm_fatal("DRIVER","INTERFACE NOT FOUND");
  endfunction
  
  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      @(negedge vif.clk)
      vif.A<=req.A;
      vif.B<=req.B;
      vif.opcode<=req.opcode;
      seq_item_port.item_done();
    end
  endtask
endclass
