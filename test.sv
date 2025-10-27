class alu_test extends uvm_test;
  `uvm_component_utils(alu_test)
  alu_env env;
  alu_base_sequence reset_sequence;
  alu_test_sequence test_sequence;


  function new(string name = "alu_test", uvm_component parent);
    super.new(name, parent);
    `uvm_info("TEST_CLASS", "inside constructor", UVM_HIGH)
  endfunction : new

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  `uvm_info("TEST_CLASS", "build_phase", UVM_HIGH)
  env =  alu_env::type_id::create("env", this);

endfunction : build_phase

function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  `uvm_info("TEST_CLASS", "connect_phase", UVM_HIGH)
endfunction : connect_phase


task run_phase (uvm_phase phase);
  super.run_phase(phase);

  `uvm_info("TEST_CLASS", "RUN phase", UVM_HIGH)
  phase.raise_objection(this);

  // start sequences between the two 
  
  reset_sequence   =  alu_base_sequence::type_id::create("reset_sequence");
  reset_sequence.start(env.agent.sequencer);
  #10;

  repeat(100) begin 
    test_sequence   =  alu_test_sequence::type_id::create("test_sequence");
    test_sequence.start(env.agent.sequencer);
    #10;
  end

  phase.drop_objection(this);
  


endtask : run_phase


endclass : alu_test



