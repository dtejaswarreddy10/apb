
module top;

	bit PCLK;

	initial begin

      repeat(500) #1 PCLK++;

	end

  	inter_face intf(PCLK);

	test h_test;

  	amba_3_apb_protocal DUV ( 	. PCLK(PCLK),
                           		. PRESET(intf.PRESET),
                           		. PADDR(intf.PADDR),
                           		. PWRITE(intf.PWRITE),
                           		. PSEL(intf.PSEL),
                           		. PENABLE(intf.PENABLE),
                           		. PWDATA(intf.PWDATA),
                           		. PREADY(intf.PREADY),
                           		. PRDATA(intf.PRDATA),
                           		. PSLVERR(intf.PSLVERR) ) ;

	initial begin

		h_test = new(intf);

		h_test.run();
      
      	

	end
  
  	initial begin
      
      	$dumpfile("dump.vcd");
      
      	$dumpvars;
      
    end


endmodule

