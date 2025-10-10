class input_monitor;
  
  	bit[31:0] address;
  
  	bit signal;
  
  	bit [31:0]  wdata;
  
  	//bit[31:0] memory[4294967295:0];

	bit [31:0] memory[31:0];
  
  	transaction h_trans;
  
  	mailbox h_mbox;
  
  	virtual inter_face h_intf;
  
  	function new(virtual inter_face h_intf,mailbox h_mbox);
    
      	this.h_intf = h_intf;
      
      	this.h_mbox = h_mbox;

		$display($time," ******* MEMORY IS CREATED FOR THE INPUT MONITOR CLASS *******");
    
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

			//$display($time," THE MEMBER VALUES AFTER SELF CHECK IN THE INPUT MONITOR CLASS IS = %p",h_trans);
			fork

			self_check();

			join

			h_mbox.put(h_trans);
      
      	end
      
    endtask

//***************************task relatedto self check******************

	task write_read();

		fork

			if(h_trans.PRESET) begin

						//if((h_trans.PSEL==1) && (h_trans.PENABLE==0)) begin

							//h_mbox.put(h_trans);

							//$display($time," THE MEMBER VALUES AFTER SELF CHECK IN THE INPUT MONITOR CLASS IS = %p",h_trans);

							//@(h_intf.cb_monitor);

							//$display($time," THE MEMBER VALUES AFTER SELF CHECK IN THE INPUT MONITOR CLASS IS = %p",h_trans);
                  
                  			if((h_trans.PSEL==1) && (h_trans.PENABLE==1) && (h_trans.PWRITE == 1)) begin
                    
                    			memory[h_trans.PADDR] = h_trans.PWDATA;

								//h_mbox.put(h_trans);

							end
//----------------------------------------
							else if((h_trans.PSEL==1) && (h_trans.PENABLE==1) && (h_trans.PWRITE == 0)) begin
                    
                    			h_trans.PRDATA = memory [h_trans.PADDR];

								//h_mbox.put(h_trans);

							end
//--------------------------------
						//end
                      
                    end
                  
                  	else begin
                      
                      foreach(memory[location]) begin
                        
                      end
                      
                    end

		join 

	endtask

	task error_signal();

		//fork 

			begin  // slave error
                  
                  	if(h_trans.PRESET) begin

						//address = 0;
                      
						//signal  = 0;
                      
						//wdata   = 0;

                
                  		if((h_trans.PSEL==1) && (h_trans.PENABLE==0)) begin
                    
                    		address = h_trans.PADDR;
                    
                    		signal  = h_trans.PWRITE;
                    
                   	 		wdata   = h_trans.PWDATA;
                    
                  		end

						else begin

							address = address;

							signal  = signal;

							wdata   = wdata;

						end
                      
                    end
                  
                  	else begin
                    
                      	address = 0;
                      
						signal  = 0;
                      
						wdata   = 0;
                      
                  	end
                  
              	//end
              
              	//begin
                  
                  	if(h_trans.PRESET) begin
                
                  		if((h_trans.PSEL==1) && (h_trans.PENABLE==1)) begin
                    
                      		if((address !=  h_trans.PADDR) || (signal  != h_trans.PWRITE) || (wdata   != h_trans.PWDATA) ||(h_trans.PADDR > ($size(memory))))
                        
                        		h_trans.PSLVERR = 1;
                      
                      		else
                        
                        		h_trans.PSLVERR = 0;
                    
                  		end

						else begin
						
							h_trans.PSLVERR = 0;

						end
                      
                    end
                  
                  	else begin
                    
                    	h_trans.PSLVERR = 0;
                    
                  	end
                  
                
              	end

		//join

	endtask

	task ready_signal();

		fork

			begin  //ready signal
                  
                  	if(h_trans.PRESET) begin
                  
                  		if((h_trans.PSEL==1) && (h_trans.PENABLE==1))
                    
                    		h_trans.PREADY = 1;
                  
                  		else 
                    
                    		h_trans.PREADY = 0;
                      
                    end
                  
                  	else begin
                    
                      h_trans.PREADY = 0;   // we can pur x also
                      
                  	end
                
              	end

		join

	endtask


	task self_check();

		fork
			
			write_read();
			
			error_signal();

			ready_signal();

		join

	endtask



  
  
endclass

