class sample_test extends base_test;
  `uvm_component_utils(sample_test)

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : sample_test


function sample_test::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void sample_test::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase


function void sample_test::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase


task sample_test::run_phase(uvm_phase phase);
  super.run_phase(phase);
  phase.phase_done.set_drain_time(this, 10ns);
  phase.raise_objection(this, "sample_test active");
  phase.drop_objection(this, "sample_test complete");
endtask : run_phase
