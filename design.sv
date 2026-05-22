module APB_slave#(parameter DATA_WIDTH=32, ADDR_WIDTH=16)(
  input PCLK,PRESETn,
  input [ADDR_WIDTH-1:0] PADDR,input [2:0] PPROT,
  input PSELx, PENABLE, PWRITE,
  input[DATA_WIDTH-1:0]PWDATA,input [(DATA_WIDTH/8)-1:0] PSTRB,
  input PWAKEUP,
  
  output reg PREADY,output reg [DATA_WIDTH-1:0] PRDATA,output reg PSLVERR);
  
  reg [DATA_WIDTH-1:0]mem[2**ADDR_WIDTH-1:0];    
  reg [1:0]state;
  reg [1:0]next_state;
 
  
  parameter IDLE=2'b00;
  parameter SETUP=2'b01;
  parameter ACCESS=2'b10;

  parameter  DELAY=0;
  
  always@(posedge PCLK)
    begin
      if(!PRESETn)
        begin
           foreach(mem[i])
                  begin
                    mem[i]<=(2** DATA_WIDTH-1);
                  end
          state<=IDLE;
          next_state<=IDLE;
        end
      else
        begin
          state<=next_state;
        end
    end
  

  always @(*)
    begin
          case(state)
            IDLE:
              begin
                PREADY<=0;
                PSLVERR<=0;
                PRDATA<=0;
                if(PSELx==1'b1 && PENABLE==1'b0)
                    next_state<=SETUP;
              end
            SETUP:
              begin
                if(PSELx==1'b1 && PENABLE==1'b1)
                  begin
                    if(DELAY>0)
                      begin
                        for(int i=0;i<DELAY;i++)
                          @(posedge PCLK) PREADY<=0;
                      end
                    begin
                      PREADY<=1'b1;
                      next_state<=ACCESS;
                      acess_t(); 
                    end
                  end
              end
            ACCESS:
              begin
                if(PSELx==1'b1 && PENABLE==1'b0)
                  next_state<=SETUP;
                else
                  begin
                   next_state=IDLE;
                    PRDATA<=0;
                  end
                PREADY<=0;
              end
          endcase
        end
    
  
  task acess_t();
    if(PADDR<((2**ADDR_WIDTH)-1))
      begin
        if(PWRITE)
          begin
            if(PSTRB==4'b1111)
              mem[PADDR]<=PWDATA;
            else if(PSTRB<(2**(DATA_WIDTH/8)-1))
              begin
                foreach(PSTRB[i])
                  begin
                    if(PSTRB[i])
                      begin
                        mem[PADDR][(8*i)+:8]<=PWDATA[(8*i)+:8]; //array slicing
                      end
                  end
              end
            else
              begin
                PREADY<=1'b1;
                PSLVERR<=1'b1;
              end
          end
        else
          begin
            PRDATA<=mem[PADDR];
            
          end
      end
    else
      begin
        PREADY<=1'b1;
        PSLVERR<=1'b1;
      end
  endtask 
endmodule