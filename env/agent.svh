class agent extends uvm_agent;
   `uvm_component_utils(agent)

   driver driverh;
   sequencer seqrh;
   monitor monitorh;

   extern function new(string name, uvm_component parent);
   extern function void build_phase(uvm_phase phase);
   extern function void connect_phase(uvm_phase phase);

   extern task run_phase(uvm_phase phase);

endclass


function agent::new(string name, uvm_component parent);
   super.new(name, parent);
endfunction


function void agent::build_phase(uvm_phase phase);
   super.build_phase(phase);
   if (get_is_active() == UVM_ACTIVE)
   begin
      driverh = driver::type_id::create("driverh", this);
      seqrh = sequencer::type_id::create("seqrh", this);
   end

   monitorh = monitor::type_id::create("monitorh", this);
endfunction


function void agent::connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   if (get_is_active() == UVM_ACTIVE)
      driverh.seq_item_port.connect(seqrh.seq_item_export);
endfunction


task agent::run_phase(uvm_phase phase);
endtask

