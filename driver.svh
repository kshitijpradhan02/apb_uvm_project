class driver extends uvm_driver#(seq_item);
  `uvm_component_utils(driver)
  
  
  virtual intf vif;
  seq_item seq;
  
  function new(string name="driver",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual intf)::get(this,"","vif",vif))
      `uvm_info(get_type_name,"is not set at the top module",UVM_LOW);
  endfunction
  
  task run_phase(uvm_phase phase);
    forever 
      begin
        seq_item_port.get_next_item(seq);
        // IDLE
        if(!vif.PRESETn)
          begin
           
            vif.PWAKEUP<=seq.PWAKEUP;
           
        end
         
        wait(vif.PRESETn);
         vif.PSELx<=1'b0;
         vif.PENABLE<=1'b0;
         vif.PWRITE<=seq.PWRITE;
       @(posedge vif.PCLK);
        //setup
          vif.PSELx		<=1'b1; 
          vif.PENABLE	<=1'b0;
          vif.PADDR		<=seq.PADDR;
          vif.PWRITE	<=seq.PWRITE;
          vif.PWDATA	<=seq.PWDATA;
          vif.PSTRB		<=seq.PSTRB;
          vif.PPROT		<=seq.PPROT;
        
       // acess phase
       @(posedge vif.PCLK);
        vif.PSELx	<=1'b1; 
        vif.PENABLE	<=1'b1;
        
        wait(vif.PREADY == 'b1);
           @(posedge vif.PCLK);
           vif.PSELx <=1'b0;
           vif.PENABLE <=1'b0;
        
        `uvm_info(get_type_name,$sformatf("PWAKEUP=%0d PSELx=%0d PENABLE=%0d PADDR=%0h PWRITE=%0d PWDATA=%0h PSTRB=%0d  PPROT=%0d",vif.PWAKEUP,vif.PSELx,vif.PENABLE,vif.PADDR,vif.PWRITE,vif.PWDATA,vif.PSTRB,vif.PPROT),UVM_LOW);   
        
        seq.PRDATA<=vif.PRDATA;
        seq.PREADY<=vif.PREADY;
        seq.PSLVERR<=vif.PSLVERR;
        
        `uvm_info(get_type_name,$sformatf("PREADY=%0d PRDATA=%0d",seq.PREADY,seq.PRDATA),UVM_LOW);  
        
         if(seq.PSLVERR)
           `uvm_warning(get_type_name,$sformatf("PSLVERR=%0d ",seq.PSLVERR));     
        seq_item_port.item_done;
      end
  endtask
endclass