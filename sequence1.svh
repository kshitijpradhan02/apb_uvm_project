class sequence1 extends uvm_sequence#(seq_item);
  `uvm_object_utils(sequence1)
  
  seq_item seq;
 
  
  function new(string name="sequence1");
    super.new(name);
  endfunction
  
 
  virtual task body();
    
  endtask
endclass

class sequence_random extends sequence1;
  `uvm_object_utils(sequence_random)
  
   seq_item seq;
  
  function new(string name="sequence_w");
    super.new(name);
  endfunction
  
  task body();
      
    repeat(1)
      begin
        seq=seq_item::type_id::create("seq");
        wait_for_grant();
        seq.randomize();
        seq.print();
        send_request(seq);
        wait_for_item_done();
        
    end
  endtask
endclass

class sequence_w extends sequence1;
  `uvm_object_utils(sequence_w)
  
  function new(string name="sequence_w");
    super.new(name);
  endfunction
  seq_item seq;
  

  
  task body();
    repeat(1)
      begin
        seq=seq_item::type_id::create("seq");
        wait_for_grant();
        seq.randomize() with {seq.PWRITE==1'b1;};
         seq.print();
        send_request(seq);
        wait_for_item_done();
      end
  endtask 
endclass

class sequence_r extends sequence1;
  `uvm_object_utils(sequence_r)
  
  function new(string name="sequence_r");
    super.new(name);
  endfunction
  seq_item seq;
  
  task body();
    repeat(1)
      begin
        seq=seq_item::type_id::create("seq");
        wait_for_grant();
        seq.randomize() with {seq.PWRITE==1'b0;};
        seq.print();
        send_request(seq);
        wait_for_item_done();
        
      end
  endtask 
endclass
  

class sequence_w_r extends sequence1;
  `uvm_object_utils(sequence_w_r)
  
  seq_item seq;
//    int q[$];
  int temp_adrr;
  
  function new(string name="sequencer_w_r");
    super.new(name);
  endfunction
  
  task body();
   // seq=seq_item::type_id::create("seq");
    
    repeat(1)
      begin
        seq=seq_item::type_id::create("seq");
    
        wait_for_grant();
        seq.randomize()with {seq.PWRITE==1;};
        temp_adrr=seq.PADDR;
        $display($time);
        seq.print();        
        send_request(seq);
        wait_for_item_done();

        
        //seq=seq_item::type_id::create("seq");
    
        wait_for_grant();
        seq.randomize()with {seq.PWRITE==0;seq.PADDR==temp_adrr;};
        $display($time);
        seq.print();
        send_request(seq);
        wait_for_item_done();
      
      end
  endtask 
endclass