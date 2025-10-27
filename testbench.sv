`timescale 1ns/1ns
`define CLK_PRD 20 

import uvm_pkg::*;
`include "uvm_macros.svh"
`include "interface.sv"
`include "sequence_item.sv"
`include "sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"

module top();

logic clk;
alu_interface  intfs(.clk(clk));

alu dut(
  .clk(intfs.clk)
  ,.reset(intfs.reset)
  ,.A(intfs.a)
  ,.B(intfs.b)
  ,.opcode(intfs.opcode)
  ,.alu_out(intfs.result)
  ,.carry_out(intfs.carry_out)
);

/*
what du u think if I do  an online formation abou uvm and I add it to my CV ?? yeessssssssss 
this xht I think too 
but I have to lean a lot  of sides before i START EIT 
BUT IT I,PQCTS RHS JUST THE FQCT OF HQVING Q CERTIFICQTION SECTION IN UR RESU,E GIVES Q BETTER INTERPRETQTION 
YEAH i WILL LOOK*/

//==============================================
//              INTERFACE HANDLE
//==============================================
initial begin
    uvm_config_db#(virtual alu_interface)::set(null, "*","vif",intfs);
end
//==============================================
//              RUN TEST
//==============================================

initial begin
  run_test("alu_test");    
end


//==============================================
// clock process
//==============================================
initial begin 
  clk  =  1'b0;
  # `CLK_PRD;
  forever  begin
    clk  =  ~clk;
    # `CLK_PRD;
  end 
end 

// limit test duartion
initial begin 
    # 5000;
    $display("END TEST");         
    $finish();
end 
//==============================================
//  dump file
//==============================================
initial begin
  $dumpfile("dump.vcd");
  $dumpvars();  
end


endmodule : top