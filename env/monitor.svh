class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : monitor


function monitor::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void monitor::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase


function void monitor::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase


task monitor::run_phase(uvm_phase phase);
  super.run_phase(phase);
endtask : run_phase
