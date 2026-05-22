class seq_item extends uvm_sequence_item;

  rand bit [ADDR_WIDTH-1:0] PADDR;
  rand bit [2:0] PPROT;
  rand bit PSELx;
  rand bit PENABLE;
  rand bit PWRITE;
  rand bit[DATA_WIDTH-1:0]PWDATA;
  rand bit [(DATA_WIDTH/8)-1:0] PSTRB;
  rand bit PWAKEUP;
  
  // output of slave
  bit PREADY;
  bit [DATA_WIDTH-1:0] PRDATA;
  bit PSLVERR;
  
  function new(string name="seq_item");
    super.new(name);
  endfunction 
  
  `uvm_object_utils_begin(seq_item)
  `uvm_field_int(PADDR,UVM_ALL_ON)
  `uvm_field_int(PPROT,UVM_ALL_ON)
  `uvm_field_int(PSELx,UVM_ALL_ON)
  `uvm_field_int(PENABLE,UVM_ALL_ON)
  `uvm_field_int(PWRITE,UVM_ALL_ON)
  `uvm_field_int(PWDATA,UVM_ALL_ON)
  `uvm_field_int(PSTRB,UVM_ALL_ON)
  `uvm_field_int(PWAKEUP,UVM_ALL_ON)
  `uvm_object_utils_end
  
  
  constraint protection {PPROT==0;};
  
  constraint data {PWDATA<50;};
  
  constraint wakeup {PWAKEUP==1'b1;};
  
  constraint addr {PADDR<50;};
  
 //constraint strb {PSTRB ==4'b1111;};
endclass