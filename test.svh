`include "package.svh"
class test extends uvm_test;
  
  `uvm_component_utils(test)
  
  env e;
  sequence_random seq;
  
  function new(string name="test",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    e=env::type_id::create("env",this);
  endfunction
  
  task run_phase(uvm_phase phase);
    seq=sequence_random::type_id::create("seq");
    phase.raise_objection(this);
    repeat(1)
      begin
        seq.start(e.agt.seqr);
        #20;
      end
    phase.drop_objection(this);
  endtask 
endclass


class w extends uvm_test;
  `uvm_component_utils(w)
  
  env e;
  sequence_w seq_w;
  
  function new(string name="w",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    e=env::type_id::create("env",this);
  endfunction
  
  task run_phase(uvm_phase phase);
    seq_w=sequence_w::type_id::create("seq_w");
    phase.raise_objection(this);
    repeat(1)
      begin
        seq_w.start(e.agt.seqr);
        #20;
      end
    phase.drop_objection(this);
  endtask
 
endclass


class r extends uvm_test;
  `uvm_component_utils(r)
  
  env e;
  sequence_r seq_r;
 
  
  function new(string name="r",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    e=env::type_id::create("env",this);
  endfunction
  
  task run_phase(uvm_phase phase);
    seq_r=sequence_r::type_id::create("seq_r");
    phase.raise_objection(this);
    repeat(1)
      begin
        seq_r.start(e.agt.seqr);
        #20;
      end
    phase.drop_objection(this);
  endtask
 
endclass


class w_r extends uvm_test;
  `uvm_component_utils(w_r)
  
  env e;
  sequence_w_r seq_w_r;
 
  
  function new(string name="w_r",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    e=env::type_id::create("env",this);
  endfunction
  
  task run_phase(uvm_phase phase);
    seq_w_r=sequence_w_r::type_id::create("seq_w_r");
    phase.raise_objection(this);
    repeat(1)
      begin
        seq_w_r.start(e.agt.seqr);
        #20;
      end
    phase.drop_objection(this);
  endtask
 
endclass