class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)
  
  uvm_analysis_port#(seq_item) item_collect_port;
  seq_item seq;
  virtual intf vif;
  
  function new(string name="monitor",uvm_component parent=null);
    super.new(name,parent);
    item_collect_port=new("item_collect_port",this);
    seq=new();
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual intf)::get(this,"","vif",vif))
      `uvm_info(get_type_name,"is not set at the top module",UVM_LOW);
  endfunction
  
  task run_phase(uvm_phase phase);
    forever begin
      wait(vif.PRESETn);
      @(posedge vif.PCLK);
      seq.PWAKEUP=vif.PWAKEUP;  
      if(vif.PSELx==1'b1 && vif.PENABLE==1'b1)
        begin
          seq.PSELx=vif.PSELx;
          seq.PENABLE=vif.PENABLE;
          seq.PADDR=vif.PADDR;
          seq.PWRITE=vif.PWRITE;
          seq.PWDATA=vif.PWDATA;
          seq.PSTRB=vif.PSTRB;
          seq.PPROT=vif.PPROT;
          if(vif.PREADY==1)
            begin
              seq.PREADY=vif.PREADY;
              if(vif.PWRITE==0)
                  seq.PRDATA=vif.PRDATA;
              else
                 seq.PWDATA=vif.PWDATA;
              if(vif.PSLVERR)
                seq.PSLVERR=vif.PSLVERR;
              item_collect_port.write(seq);
            end
           `uvm_info(get_type_name(),$sformatf("PWAKEUP=%0d PSELx=%0d PENABLE=%0d PADDR=%0h PWRITE=%0d PWDATA=%0h PSTRB=%0h PPROT=%0d", seq.PWAKEUP,seq.PSELx,seq.PENABLE,seq.PADDR,seq.PWRITE,seq.PWDATA,seq.PSTRB,seq.PPROT),UVM_LOW);
        end           
      `uvm_info(get_type_name,$sformatf("PREADY=%0d PRDATA=%0h",seq.PREADY,seq.PRDATA),UVM_LOW); 
      if(seq.PSLVERR)
        `uvm_warning(get_type_name,$sformatf("PSLVERR=%0d ",seq.PSLVERR));   
    end
  endtask
endclass