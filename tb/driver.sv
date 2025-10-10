
class driver;
  
  	transaction h_trans;
  
  	mailbox h_mbox;
  
  	virtual inter_face h_intf;
  
  	function new(virtual inter_face h_intf,mailbox h_mbox);
    
      	this.h_intf = h_intf;
      
      	this.h_mbox = h_mbox;

		$display($time," ******* MEMORY IS CREATED FOR THE DRIVER CLASS *******");
    
    endfunction
  
  	task run();
    
      	h_trans = new();
      
      forever @(h_intf.cb_driver) begin
        
          	h_mbox.get(h_trans);
          
          	h_intf.cb_driver.PRESET  <= h_trans.PRESET;
          
         	h_intf.cb_driver.PADDR   <= h_trans.PADDR;
          
          	h_intf.cb_driver.PWRITE  <= h_trans.PWRITE;
          
          	h_intf.cb_driver.PSEL    <= h_trans.PSEL;
          
          	h_intf.cb_driver.PENABLE <= h_trans.PENABLE;
          
          	h_intf.cb_driver.PWDATA  <= h_trans.PWDATA;
        
      	end
    
  	endtask
  
  
endclass

