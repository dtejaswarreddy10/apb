
module amba_3_apb_protocal(

	input PCLK,

	input PRESET,
  
  	input [31:0] PADDR,
  
	input PWRITE,
  
	input PSEL,
  
	input PENABLE,
  
  	input [31:0] PWDATA,
  
	output reg PREADY,
  
  	output reg [31:0] PRDATA,
  
  	output reg PSLVERR

	);

	reg [31:0] mem [32];
  
	typedef enum {idle = 0, setup = 1, access = 2, transfer = 3} state_type;
  
	state_type state = idle;
  
  	always@(posedge PCLK) begin
      
		if(PRESET == 1'b0) begin
          
			state <= idle;
          
			PRDATA <= 32'h00000000;
          
			PREADY <= 1'b0;
          
			PSLVERR <= 1'b0;
          
          	for(int i = 0; i < 32; i++) begin

				mem[i] <= 0;
              
			end
          
		end
      
		else begin
          
			case(state)
              
				idle : begin
                  
					PRDATA <= 32'h00000000;
                  
					PREADY <= 1'b0;
                  
					PSLVERR <= 1'b0;
                  
					state <= setup;
                  
				end
              
				setup: begin
                  
					if(PSEL == 1'b1)
                      
						state <= access;
                  
					else
                      
						state <= setup;
                  
				end
              
				access: begin
                  
        	      	if(PWRITE && PENABLE) begin
                      
        	          	if(PADDR < 32) begin
                          
							mem[PADDR] <= PWDATA;
                          
							state <= transfer;
                          
							PSLVERR <= 1'b0;
	
							PREADY <= 1'b1;
                          
						end
                      
						else begin
                          
							state <= transfer;
                          
							PREADY <= 1'b1;
                          
							PSLVERR <= 1'b1;
                          
						end
                      
					end
                  
        	      	else if (!PWRITE && PENABLE) begin
                      
        	          	if(PADDR < 32) begin
                          
							PRDATA <= mem[PADDR];
                          
							state <= transfer;
                          
							PREADY <= 1'b1;
                          
							PSLVERR <= 1'b0;
                          
						end
                      
						else begin
                          
							state <= transfer;
                          
							PREADY <= 1'b1;
                          
							PSLVERR <= 1'b1;
                          
							PRDATA <= 32'hxxxxxxxx;
                          
						end
                      
					end
                  
					else
                      
						state <= setup;
                  
					end
	
				transfer: begin
                  
					state <= setup;
                  
					PREADY <= 1'b0;
                  
					PSLVERR <= 1'b0;
                  
				end
              
			default : state <= idle;
              
			endcase
          
		end
	end
/*
	initial begin 

		$monitor($time,"THE VALUES INSIDE DUV ARE PRESET = %d, PADDR =%d , PWRITE =%d , PSEL =%d , PENABLE =%d , PWDATA = %d, PREADY =%d , PRDATA =%d , PSLVERR =%d ",PRESET,PADDR,PWRITE,PSEL,PENABLE,PWDATA,PREADY,PRDATA,PSLVERR);


	end*/
  
endmodule

