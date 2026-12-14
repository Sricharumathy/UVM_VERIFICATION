class transaction extends uvm_sequence_item;
  rand bit a;
  rand bit b;
  rand bit c;
  bit sum;
  bit carry;

  function new(string name = "transaction");
    super.new(name);
  endfunction

  `uvm_object_utils_begin(transaction)
    `uvm_field_int(a,     UVM_ALL_ON)
    `uvm_field_int(b,     UVM_ALL_ON)
    `uvm_field_int(c,     UVM_ALL_ON)
    `uvm_field_int(sum,   UVM_ALL_ON)
    `uvm_field_int(carry, UVM_ALL_ON)
  `uvm_object_utils_end
endclass
