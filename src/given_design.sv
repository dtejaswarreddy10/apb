module amba_3_apb_protocal (input PCLK,
                  input PRESET,
                  input [31:0]PADDR,
                  input PWRITE,
                  input PSEL,
                  input PENABLE,
                  input [31:0]PWDATA,
                  output reg PSLVERR,                 
                  output reg PREADY,
                  output reg [31:0]PRDATA
                  );

reg [31:0]read_only;
reg [31:0]write_only;
reg [31:0]read_write;
reg [31:0]fixed_only=32'hAA;
reg psel1;
reg PENABLE1;
reg [31:0]address1;
reg PWRITE1;
reg [31:0]PWDATA1;


////////////////////////   LOGIC FOR DATA read and write   //////////////////////////////////////////////
  

always@(posedge PCLK)
begin
   read_only<=write_only;
          
   psel1<=PSEL;

   PENABLE1<=PENABLE;

   address1<=PADDR;

   PWRITE1<=PWRITE;
  
   PWDATA1<=PWDATA;

end




always@(posedge PCLK)
begin
  

   if(~PRESET)
      begin
      PRDATA<=0;
      PSLVERR<=0;
      PREADY<=0;
      read_only<=0;
      write_only<=0;
      read_write<=0;
      fixed_only=32'hAA;
      end


   else if(PENABLE && PSEL && ~PENABLE1 && psel1 &&(PWDATA==PWDATA1) && (PADDR==address1) && (PWRITE==PWRITE1))
          
    begin


           PSLVERR<=0;
           PREADY<=0;
           PRDATA<=0;    
           case(PADDR)

               32'd0:     begin 
                    
                              if(PWRITE)
                         
                                    begin
                                    PREADY<=1;
                                    PSLVERR<=0;
                                 
                                    end

                             else
      
                                    begin
                                    PREADY<=1;
                                    PRDATA<=read_only;
                                    end 
 
                            end



              32'd4:      begin
  
                                if(PWRITE)

                                    begin
                                    PREADY<=1;
                                    read_write<=PWDATA;
                                    end
                         
                                else

                                    begin
                                   	PREADY<=1;

	                                PRDATA<=read_write;
                                    end

                         end



               32'd8:     begin
                         
                                if(PWRITE)

                                    begin
                                    PREADY<=1;
                                    write_only<=PWDATA;
                                    end

                                else
                         
                                    begin
                                    PREADY<=1; 
                                    PSLVERR<=1;
                                    PRDATA<=32'dx;
                                    end

                           end
                    
                         
                     
      
               
               
             32'd12:      begin

                               if(PWRITE)

                                    begin
                                    PREADY<=1;
                                    PSLVERR<=1;              
                                    end

                               else
 
                                    begin
                                    PREADY<=1;
                                    PRDATA<=fixed_only;
                                    end
                          end


             default:     begin
                                   if(PWRITE)

                                    begin
                                    PREADY<=1;
                                    PSLVERR<=1;              
                                    end

                               else
 
                                    begin
                                    PREADY<=1;
                                    PSLVERR<=1;              
                                    PRDATA<=32'h40;

                                  
                                    end

                       end
              endcase
               
            
      end

  else if( PENABLE && PSEL && ~PENABLE1 && psel1 && ((PWDATA!=PWDATA1) || (PADDR!=address1) || (PWRITE!=PWRITE1)))

            begin
  
             PREADY<=1;
              PSLVERR<=1;
	    if(!PWRITE1)
		PRDATA<=32'hx;
           end
   else if( PENABLE && PSEL && ~PENABLE1 && ~psel1 )


            begin
  
             PREADY<=1;
              PSLVERR<=1;
		 if(!PWRITE1)
		PRDATA<=32'hx;	  
           end

   else if( ~PENABLE)

           begin
        
            PREADY<=0;
            PSLVERR<=0;
            PRDATA<=0;
          end
         

               else

                        begin
                        PREADY<=0;
                        PSLVERR<=0;
                        PRDATA<=0;
                        end               

end



   
endmodule


