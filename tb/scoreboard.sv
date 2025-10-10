class scoreboard;
  
  	transaction h_self_trans,h_duv_trans;
  
  	mailbox h_self_mbox,h_duv_mbox;
  
  	function new(mailbox h_self_mbox,h_duv_mbox);
    
    	this.h_self_mbox = h_self_mbox;
    
    	this.h_duv_mbox  = h_duv_mbox;
    
  	endfunction
  
  	task run();
    
    	h_self_trans = new();
    
    	h_duv_trans  = new();
    
    	forever begin

	  		h_duv_mbox.get(h_duv_trans);

	  		h_self_mbox.get(h_self_trans);
		
          	if( (h_self_trans.PRESET   == h_duv_trans.PRESET)&&
               	(h_self_trans.PADDR    == h_duv_trans.PADDR)&&
         		(h_self_trans.PWRITE   == h_duv_trans.PWRITE)&&
               	(h_self_trans.PSEL     == h_duv_trans.PSEL)&&
               	(h_self_trans.PENABLE  == h_duv_trans.PENABLE)&&
         		(h_self_trans.PWDATA   == h_duv_trans.PWDATA)&&
               	(h_self_trans.PREADY   == h_duv_trans.PREADY)&&
               	(h_self_trans.PRDATA   == h_duv_trans.PRDATA)&&
               	(h_self_trans.PSLVERR  == h_duv_trans.PSLVERR)) begin

					//$display("---------------------IN THE SCOREBOARD---------------------------");

	  				$display($time,"==============================PASS =======================>" );

					//$display($time,"SELF_CHECK DATA IS = %P",h_self_trans);
	
        			//$display($time," DUV DATA IS       = %P",h_duv_trans);

					//$display("************************************************************************************************************\n");

			end

	  		else begin

				//$display("---------------------IN THE SCOREBOARD---------------------------");

				$display($time,"@@@@@@@@@@@@@@@@@@@@@@@@@@@@@FAIL@@@@@@@@@@@@@@@@@@@@@@@@ ");

				//$display($time,"SELF_CHECK DATA IS = %P",h_self_trans);

        		//$display($time," DUV DATA IS       = %P",h_duv_trans);


				//$display("************************************************************************************************************\n");

	  		end

		end
    
  	endtask
  
endclass
