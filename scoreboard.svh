class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)
  
  uvm_analysis_imp#(seq_item,scoreboard) item_collect_export;
  
  seq_item q[$];
  reg [DATA_WIDTH-1:0]mem[2**ADDR_WIDTH-1:0];   
  
  function new(string name="scoreboard",uvm_component parent);
    super.new(name,parent);
    item_collect_export=new("item_collect_export",this);
    foreach(mem[i])
            begin
              mem[i]<=(2** DATA_WIDTH-1);
            end
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  endfunction
  
  function void write(seq_item seq);
    q.push_back(seq);
  endfunction 
  
  task run_phase(uvm_phase phase);
    forever begin
      seq_item seq;
      wait(q.size()>0);
      seq=q.pop_back();
      wait(seq.PREADY);
      if(seq.PWRITE==1'b0)
        begin
          if(mem[seq.PADDR]==seq.PRDATA)
            begin
              `uvm_info(get_type_name,$sformatf("**************PASS exp=%0d  actual=%0d**************",mem[seq.PADDR],seq.PRDATA),UVM_LOW);
            end
          else
            begin
              `uvm_error(get_type_name,$sformatf("addr=%0d**************FAIL exp=%0d  actual=%0d**************",seq.PADDR,mem[seq.PADDR],seq.PRDATA));
            end
        end 
      else 
        begin
          if(seq.PSTRB==4'b1111)
             mem[seq.PADDR]<=seq.PWDATA;
          else if(seq.PSTRB<(2**(DATA_WIDTH/8)-1))
              begin
                foreach(seq.PSTRB[i])
                  begin
                    if(seq.PSTRB[i])
                      begin
                        mem[seq.PADDR][(8*i)+:8]<=seq.PWDATA[(8*i)+:8]; //array slicing
                      end
                  end
              end
        end
    end
  endtask
endclass