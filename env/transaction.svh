class transaction extends uvm_sequence_item;
  `uvm_object_utils(transaction)

  extern function new(string name = "transaction");

endclass : transaction


function transaction::new(string name = "transaction");
  super.new(name);
endfunction : new
