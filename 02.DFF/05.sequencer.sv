class dffsequencer extends uvm_sequencer #(sequenceitem);
  `uvm_component_utils(dffsequencer)
  function new(string name="dffsequencer",uvm_component parent);
    super.new(name,parent);
  endfunction
endclass
