class fa_sequence extends uvm_sequence#(transaction);
  `uvm_object_utils(fa_sequence)

  function new(string name = "fa_sequence");
    super.new(name);
  endfunction

  task body();
    transaction tx;
    repeat(8) begin
      tx = transaction::type_id::create("tx");
      start_item(tx);
      assert(tx.randomize());
      finish_item(tx);
    end
  endtask
endclass
