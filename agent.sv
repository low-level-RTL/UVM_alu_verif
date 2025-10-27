class alu_agent extends uvm_agent;
`uvm_component_utils(alu_agent)

alu_sequencer sequencer;
alu_driver    driver;
alu_monitor   monitor;

function new( string name = "alu_agent", uvm_component parent);
   super.new(name, parent);
  `uvm_info("AGENT_CLASS", "inside constructor", UVM_HIGH)
endfunction : new

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  `uvm_info("AGENT_CLASS", "build_phase", UVM_HIGH)
  sequencer =  alu_sequencer::type_id::create("sequencer", this);
  driver =  alu_driver::type_id::create("driver", this);
  monitor =  alu_monitor::type_id::create("monitor", this);


endfunction : build_phase

function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  `uvm_info("AGENT_CLASS", "connect_phase", UVM_HIGH)

  //we need to connect the sequence item with the sequencer to exchange the generated sequences

  driver.seq_item_port.connect(sequencer.seq_item_export);
endfunction : connect_phase


task run_phase (uvm_phase phase);
  super.run_phase(phase);

  // LOGIC

endtask : run_phase

endclass : alu_agent



