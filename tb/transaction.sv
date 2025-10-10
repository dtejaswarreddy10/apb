class transaction;
  
  	rand bit PRESET;
  
  	randc bit [31:0] PADDR;
  
  	rand bit PWRITE;
  
  	rand bit PSEL;
  
  	rand bit PENABLE;
  
  	rand bit [31:0] PWDATA;
  
  	bit PREADY;
  
  	bit [31:0] PRDATA;
  
  	bit PSLVERR;

	static bit [31:0] previous_write_data;

	static bit [31:0] previous_address;

	function  void post_randomize;


		if((PSEL == 1)&& (PENABLE == 0)) begin

			previous_address = PADDR;

			previous_write_data = PWDATA;

			//$display($time,"---------------------------------prev_data = %d-------------------------------------",previous_write_data);
          
          if((PSEL == 1)&&(PENABLE == 1)) begin
            
            PWDATA = previous_write_data;
            
            PADDR = previous_address;
            
          end

		end


	endfunction

	//constraint data { soft PWDATA dist{1:= 2, [2:5]:= 10};} 

	//constraint data { soft PWDATA dist{100:/ 2, [200:1000]:/ 10};}

	constraint data { soft PWDATA dist{ [0:429496729]:/10,
										[429496730:858993459]:/10,
										[858993460:1288490188]:/10,
										[1288490189:1717986918 ]:/10,
										[1717986919:2147483647]:/10,
										[2147483648:2576980377 ]:/10,
										[2576980378:3006477106]:/10,
										[3006477107:3435973836 ]:/10,
										[3435973837:3865470565]:/10,
                                       [3865470566:4294967295]:/10};}

	constraint address{ soft PADDR inside{[0:32]};}

	constraint add_data {	(PRESET == 0) -> (PADDR == 0);
							(PRESET == 0) -> (PWDATA == 0);}
  	
	/*constraint two_cycles {	soft ((PSEL == 1)&&(PENABLE == 1))-> (PWDATA == previous_write_data);

							soft ((PSEL == 1)&&(PENABLE == 1))-> (PADDR == previous_address);}*/
  
endclass

