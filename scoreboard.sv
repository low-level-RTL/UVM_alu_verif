class alu_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(alu_scoreboard)

  // >> uvm_analysis_imp : used to broadcast  data 
  uvm_analysis_imp#(alu_sequence_item,alu_scoreboard) scoreboard_port;
  alu_sequence_item  transactions[$];


  function new(string name = "alu_scoreboard", uvm_component parent);
    super.new(name, parent);
    `uvm_info("SCB_CLASS", "inside constructor", UVM_HIGH)
  endfunction : new

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  `uvm_info("SCB_CLASS", "build_phase", UVM_HIGH)
  scoreboard_port =  new("scoreboard_port", this);

endfunction : build_phase

function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  `uvm_info("SCB_CLASS", "connect_phase", UVM_HIGH)
  //connect the scoreboard with the monitor

endfunction : connect_phase


function void write(alu_sequence_item item);

transactions.push_back(item);

endfunction:write


task run_phase (uvm_phase phase);
  super.run_phase(phase);

  `uvm_info("SCB_CLASS", "RUN phase", UVM_HIGH)

  forever begin
    //get the packet
    alu_sequence_item current_trans;
    wait((transactions.size()) != 0);
    current_trans = transactions.pop_front();
    compare(current_trans);
  end

endtask : run_phase


task  compare(alu_sequence_item current_trans);

    logic [7:0]  expected; 
    logic [7:0]  actual; 

    case (current_trans.opcode)
    4'b0000 : expected = current_trans.a + current_trans.b;
    4'b0001 : expected = current_trans.a - current_trans.b;
    4'b0010 : expected = current_trans.a * current_trans.b;
    4'b0011 : expected = current_trans.a / current_trans.b;

    default: expected =  '0;
    endcase

    actual =  current_trans.result;
    if (actual != expected) begin
        `uvm_error("COMPARE", $sformatf("Transaction Filaed !  act=%d  exp=%d" , actual, expected));
    end else begin 
        `uvm_info("COMPARE", $sformatf("Transaction Passed !  act=%d  exp=%d" , actual, expected), UVM_LOW);
    end 

    
endtask : compare


endclass : alu_scoreboard



