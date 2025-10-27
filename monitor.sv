class alu_monitor extends uvm_monitor ;
  `uvm_component_utils(alu_monitor)
  virtual alu_interface vif;
  alu_sequence_item item;

uvm_analysis_port #(alu_sequence_item) monitor_port;


  function new(string name = "alu_monitor", uvm_component parent);
    super.new(name, parent);
    `uvm_info("MONITOR_CLASS", "inside constructor", UVM_HIGH)
  endfunction : new

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  `uvm_info("MONITOR_CLASS", "build_phase", UVM_HIGH)

  if(!uvm_config_db#(virtual alu_interface)::get(this,"*","vif",vif)) begin 
    `uvm_error("MONITOR_CLASS", "Failed to get VIF from CONFIG DB")
  end 
  monitor_port   =  new("monitor_port", this);



endfunction : build_phase

function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  `uvm_info("MONITOR_CLASS", "connect_phase", UVM_HIGH)


endfunction : connect_phase


task run_phase (uvm_phase phase);
  super.run_phase(phase);

  forever begin
    item = alu_sequence_item::type_id::create("item");
    wait(!vif.reset); 
    
    //sample the input 
   @(posedge vif.clk); 
    item.a      = vif.a;
    item.b      = vif.b;
    item.opcode = vif.opcode;
    // we sample the output 
    @(posedge vif.clk);             // ge the output nexxt clock cycle ==> SPECS
    item.result     = vif.result;
    item.carry_out  = vif.carry_out;

    //we send the item to the scorboard
    monitor_port.write(item);


    
  end

endtask : run_phase


endclass : alu_monitor



