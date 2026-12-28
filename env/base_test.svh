class base_test extends uvm_test;
  `uvm_component_utils(base_test)

  env envh;

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : base_test


function base_test::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void base_test::build_phase(uvm_phase phase);
  super.build_phase(phase);
  envh = env::type_id::create("envh", this);
endfunction : build_phase


function void base_test::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase


task base_test::run_phase(uvm_phase phase);
  super.run_phase(phase);
  phase.phase_done.set_drain_time(this, 10ns);
  phase.raise_objection(this, "base_test active");
  phase.drop_objection(this, "base_test complete");
endtask : run_phase
