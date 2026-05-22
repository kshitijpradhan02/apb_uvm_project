interface intf(input logic PCLK,input logic PRESETn);
  // input for slave
  
  logic [ADDR_WIDTH-1:0] PADDR;
  logic [2:0] PPROT;
  bit PSELx;
  bit PENABLE;
  logic PWRITE;
  logic[DATA_WIDTH-1:0]PWDATA;
  logic [(DATA_WIDTH/8)-1:0] PSTRB;
  logic PWAKEUP;
  
  // output of slave
  logic PREADY;
  logic [DATA_WIDTH-1:0] PRDATA;
  logic PSLVERR;
  
  
  clocking driver_cb @(posedge PCLK);
    default input #1 output #1;
    output PADDR;
    output PPROT;
    output PSELx;
    output PENABLE;
    output PWRITE;
    output PWDATA;
    output PSTRB;
    output PWAKEUP;
    
    input PREADY;
    input PRDATA;
    input PSLVERR;
    
  endclocking 
  
  clocking monitor_cb @(posedge PCLK);
     default input #1 output #0;
    input PADDR;
    input PPROT;
    input PSELx;
    input PENABLE;
    input PWRITE;
    input PWDATA;
    input PSTRB;
    input PWAKEUP;
    
    input PREADY;
    input PRDATA;
    input PSLVERR;

  endclocking 
  
  modport DRIVER (clocking driver_cb,input PCLK,input PRESETn);
    modport MONITOR (clocking monitor_cb,input PCLK,input PRESETn);
endinterface