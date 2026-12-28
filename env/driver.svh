class driver extends uvm_driver#(transaction);
  `uvm_component_utils(driver)

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : driver


function driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void driver::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase


function void driver::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase


task driver::run_phase(uvm_phase phase);
  super.run_phase(phase);
endtask : run_phase
