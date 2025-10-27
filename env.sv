class alu_env extends uvm_env;
`uvm_component_utils(alu_env)
alu_agent agent;
alu_scoreboard scb;


function new(string name = "alu_env", uvm_component parent);
   super.new(name, parent);
  `uvm_info("ENV_CLASS", "inside constructor", UVM_HIGH)
endfunction : new

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  `uvm_info("ENV_CLASS", "build_phase", UVM_HIGH)
  agent =  alu_agent::type_id::create("agent", this);
  scb   =  alu_scoreboard::type_id::create("scb", this);


endfunction : build_phase

function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  `uvm_info("ENV_CLASS", "connect_phase", UVM_HIGH)
  //connect the scorboard with the monitor
  //sinnce we don't have the handle we will access it in thiis way 
  agent.monitor.monitor_port.connect(scb.scoreboard_port);

endfunction : connect_phase


task run_phase (uvm_phase phase);
  super.run_phase(phase);

  // LOGIC

endtask : run_phase


endclass : alu_env



