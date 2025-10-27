class alu_base_sequence extends uvm_sequence;
  `uvm_object_utils(alu_base_sequence)
  alu_sequence_item reset_packet;


  function new(string name = "alu_base_sequence");
    super.new(name);
    `uvm_info("BASE_SEQUENCE", "inside constructor", UVM_HIGH)
  endfunction 

task body();
`uvm_info("BASE_SEQUENCE", "inside body task !", UVM_HIGH)
reset_packet  =  alu_sequence_item :: type_id :: create("reset_packet");
start_item(reset_packet);
reset_packet.randomize() with{reset == 1;};
finish_item(reset_packet);


endtask : body




endclass : alu_base_sequence


class alu_test_sequence extends uvm_sequence;
  `uvm_object_utils(alu_test_sequence)
  alu_sequence_item test_item;

  function new(string name = "alu_test_sequence");
    super.new(name);
    `uvm_info("TEST_SEQUENCE", "inside constructor", UVM_HIGH)
  endfunction 

task body();
`uvm_info("TEST_SEQUENCE", "inside body task !", UVM_HIGH)
test_item  =  alu_sequence_item :: type_id :: create("test_item");
start_item(test_item);
test_item.randomize() with{reset == 0;};
finish_item(test_item);


endtask : body




endclass : alu_test_sequence