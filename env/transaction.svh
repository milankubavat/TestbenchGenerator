class transaction extends uvm_sequence_item;
   `uvm_object_utils(transaction)

   function new(string name = "transaction");
      super.new(name);
   endfunction

endclass
