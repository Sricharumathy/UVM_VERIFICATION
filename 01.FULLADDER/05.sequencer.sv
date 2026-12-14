class fa_sequencer extends uvm_sequencer#(transaction);
  `uvm_component_utils(fa_sequencer)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass
