class generator;
  
  	transaction h_trans;
  
  	mailbox h_mbox;

  	//bit [31:0]ka;

  	function new(mailbox h_mbox);
    
    	this.h_mbox = h_mbox;

		$display($time,"******** MEMRORY IS CREATED FOR GENERATOR CLASS *****************");
    
  	endfunction

// *******************************************************************************

	task input_combinations (input preset,input pwrite,input psel,input penable);

		h_trans = new();

		assert(h_trans.randomize() with{PRESET ==preset ;  PWRITE == pwrite; PSEL == psel; PENABLE == penable; });

		h_mbox.put(h_trans);

	endtask

// ******************************************************************************************

	task consequtive_address (input preset,input [31:0]addr, input pwrite,input psel,input penable);

		h_trans = new();
	
		assert(h_trans.randomize() with {PRESET ==preset ; PADDR ==addr ; PWRITE == pwrite; PSEL == psel; PENABLE == penable; });
           
		h_mbox.put(h_trans);

	endtask


//**********************************************************************************************

//********************************************************************************
  
  //************************** write test senrios here ***********************
  
  	task basic_case();
    
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0; });
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0; });
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0; });
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1; PWRITE == 1; PSEL == 1; PENABLE == 1; });
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
    
      h_mbox.put(h_trans);
      
      h_trans = new();
      
      assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
    
      h_mbox.put(h_trans);
    
    endtask

//----------------------------------------------------------------------(1)

	task reset_test();

		h_trans = new();
      
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
    
      	h_mbox.put(h_trans);

	endtask

//#################################### SENARIOS WITH NO WAIT STATES ##############################

//*******************************initially without reset ************************************
	task no_reset_single_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task no_reset_single_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;   PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;   PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;   PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;   PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------

	task no_reset_multiple_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PADDR == 2 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PADDR == 2 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PADDR == 2 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PADDR == 2 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task no_reset_multiple_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 2 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task no_reset_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task no_reset_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task no_reset_multiple_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);


		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task no_reset_multiple_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask

//************************************ reset and then***********************************

	task reset_single_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------

	task reset_single_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task reset_multiple_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------

	task reset_multiple_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task reset_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task reset_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task reset_multiple_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);


		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//----------------------------------------------------------------------------------------------------------------------

	task reset_multiple_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ; PWRITE == 0; PSEL == 0; PENABLE == 0; });
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask

//***************************** reset active tests *********

	task reset_active_single_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------

	task reset_active_single_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------

	task reset_active_multiple_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------

	task reset_active_multiple_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------

	task reset_active_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//---------------------------------------------------------------------------------------------------------------------

	task reset_active_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask
//---------------------------------------------------------------------------------------------------------------------

	task reset_active_multiple_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);


		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//---------------------------------------------------------------------------------------------------------------------
	task reset_active_multiple_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==0 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask

//************************************* cases related to slave error ***********************************************

	task slave_error_with_address_change_during_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR ==4;  PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_data_change_during_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 1;PWDATA == 10;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_signal_change_during_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_address_change_during_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PADDR == 1; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ;  PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);



	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task no_slave_error_with_write_data_change_during_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;PWDATA == 10;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask 
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_signal_change_during_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

		


	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_address_change_during_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 10; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 10; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_data_change_during_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;PWDATA == 10;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;PWDATA == 10;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);




	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_signal_change_during_write_read_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);




	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_address_change_during_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 10; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 10; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_data_change_during_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;PWDATA == 10;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;PWDATA == 10;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask
//-----------------------------------------------------------------------------------------------------------------------------------------------

	task slave_error_with_write_signal_change_during_read_write_test;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);


	endtask

//****************** address greater than location **********************

	task ADDRESS_GREATER_THAN_LOCATIONS_DURING_WRITE_TEST;

		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 35; PWRITE == 1; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 1; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask

	task ADDRESS_GREATER_THAN_LOCATIONS_DURING_READ_TEST;


		h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 35; PWRITE == 0; PSEL == 1; PENABLE == 0;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PADDR == 35; PWRITE == 0; PSEL == 1; PENABLE == 1;});
      	h_mbox.put(h_trans);
      
      	h_trans = new();
      	assert(h_trans.randomize() with{PRESET ==1 ; PWRITE == 0; PSEL == 0; PENABLE == 0;});
      	h_mbox.put(h_trans);

	endtask


//####################################SENARIOS WITH WAIT STATES ##################################
  
endclass

