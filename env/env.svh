class env extends uvm_env;
  `uvm_component_utils(env)

  agent agenth;

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : env


function env::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void env::build_phase(uvm_phase phase);
  super.build_phase(phase);
  agenth = agent::type_id::create("agenth", this);
endfunction : build_phase


function void env::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase


task env::run_phase(uvm_phase phase);
  super.run_phase(phase);
endtask : run_phase
