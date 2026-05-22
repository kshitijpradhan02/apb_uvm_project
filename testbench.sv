// Code your testbench here
// or browse Examples
`include "constant.svh"

`include "uvm_macros.svh"
import uvm_pkg::*;
`include "interface.svh"
`include "test.svh"
module top;
  bit PCLK=1;
  bit PRESETn;
  
  always #5 PCLK=~PCLK;
  
  initial begin
    PRESETn=0;
    #20 PRESETn=1;
  end
  
  intf vif(PCLK,PRESETn);
  
  APB_slave dut(.PCLK(vif.PCLK),.PRESETn(vif.PRESETn),.PADDR(vif.PADDR),.PPROT(vif.PPROT),.PSELx(vif.PSELx),.PENABLE(vif.PENABLE),.PWRITE(vif.PWRITE),.PWDATA(vif.PWDATA),.PSTRB(vif.PSTRB),.PWAKEUP(vif.PWAKEUP),.PREADY(vif.PREADY),.PRDATA(vif.PRDATA),.PSLVERR(vif.PSLVERR));
  initial begin
    uvm_config_db#(virtual intf)::set(uvm_root::get(),"*","vif",vif);
  end
  initial begin
    run_test("w_r");
    
  end
  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
  end
endmodule

