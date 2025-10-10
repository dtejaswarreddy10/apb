
class output_monitor;
  	transaction h_trans;
  
  	mailbox h_mbox;
  
  	virtual inter_face h_intf;
  
  	function new(virtual inter_face h_intf,mailbox h_mbox);
    
      	this.h_intf = h_intf;
      
      	this.h_mbox = h_mbox;
    
  	endfunction
  
  	task run();
      
      	h_trans = new();
      	
      	forever@(h_intf.cb_monitor) begin
      
        	h_trans.PRESET  = h_intf.cb_monitor.PRESET;  
        
			h_trans.PADDR   = h_intf.cb_monitor.PADDR; 
        	
			h_trans.PWRITE  = h_intf.cb_monitor.PWRITE;
        
			h_trans.PSEL    = h_intf.cb_monitor.PSEL;
        
			h_trans.PENABLE = h_intf.cb_monitor.PENABLE; 
        
			h_trans.PWDATA  = h_intf.cb_monitor.PWDATA; 

        	h_trans.PREADY  = h_intf.cb_monitor.PREADY;
          
          	h_trans.PRDATA  = h_intf.cb_monitor.PRDATA;
          
          	h_trans.PSLVERR = h_intf.cb_monitor.PSLVERR;
        
        	h_mbox.put(h_trans);
      
      	end
      
    endtask
  
  
  
endclass
