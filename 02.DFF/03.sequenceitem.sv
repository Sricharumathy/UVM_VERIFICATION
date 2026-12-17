class sequenceitem extends uvm_sequence_item;
  rand bit rst;
  rand bit d;
  bit q;
  
  function new(string name="sequenceitem");
    super.new(name);
  endfunction
  `uvm_object_utils_begin(sequenceitem)
  `uvm_field_int(rst,UVM_ALL_ON)
  `uvm_field_int(d,UVM_ALL_ON)
  `uvm_field_int(q,UVM_ALL_ON)
  `uvm_object_utils_end
endclass
  
