class dffsequence extends uvm_sequence #(sequenceitem);
  `uvm_object_utils(dffsequence)
  function new(string name="dffsequence");
    super.new(name);
  endfunction
  task body();
    sequenceitem sq;
    repeat(8) begin
      sq=sequenceitem::type_id::create("sq");
      start_item(sq);
      assert(sq.randomize());
      finish_item(sq);
    end
  endtask
endclass
      
