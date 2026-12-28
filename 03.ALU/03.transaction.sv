class transaction extends uvm_sequence_item;
  rand bit[31:0] A;
  rand bit[31:0] B;
  rand bit [3:0] opcode;
  bit [31:0] result;
  bit C,V,Z,N;
  
  function new(string name="transaction");
    super.new(name);
  endfunction
  
  `uvm_object_utils_begin(transaction)
  `uvm_field_int(A,UVM_ALL_ON);
  `uvm_field_int(B,UVM_ALL_ON);
  `uvm_field_int(opcode,UVM_ALL_ON);
  `uvm_field_int(result,UVM_ALL_ON);
  `uvm_field_int(C,UVM_ALL_ON);
  `uvm_field_int(V,UVM_ALL_ON);
  `uvm_field_int(Z,UVM_ALL_ON);
  `uvm_field_int(N,UVM_ALL_ON);
  `uvm_object_utils_end
endclass
  
