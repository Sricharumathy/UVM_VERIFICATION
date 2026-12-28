class alu_sequence extends uvm_sequence #(transaction);
  `uvm_object_utils(alu_sequence)
  
  function new(string name="alu_sequence");
    super.new(name);
  endfunction
  
  task body();
    transaction tx;
    repeat(8) begin
      tx=transaction::type_id::create("tx");
      start_item(tx);
      assert(tx.randomize());
      finish_item(tx);
    end
  endtask
endclass
