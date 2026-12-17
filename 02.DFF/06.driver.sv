class dffdriver extends uvm_driver #(sequenceitem);
  virtual d_ff vif;
  `uvm_component_utils(dffdriver)
  
  function new(string name="dffdriver",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db #(virtual d_ff)::get(this,"","vif",vif)) begin
      `uvm_fatal("DRIVER","INTERFACE NOT FOUND")
    end
  endfunction
  
  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      drive();
      seq_item_port.item_done();
    end
  endtask
  virtual task drive();
    @(negedge vif.clk);
    vif.rst<=req.rst;
    vif.d<=req.d;
  endtask
endclass
      
     
      
      
     
      
    
