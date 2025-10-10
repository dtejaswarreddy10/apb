`timescale 1ns/1ps

interface inter_face(input logic PCLK);

	logic PRESET;
  
  	logic [31:0] PADDR;
  
  	logic PWRITE;
  
	logic PSEL;
  
    logic PENABLE;
  
  	logic [31:0] PWDATA;
  
	logic PREADY;
  
  	logic [31:0] PRDATA;
  
    logic PSLVERR;

  	clocking cb_driver@(posedge PCLK);

		input  PREADY,PRDATA,PSLVERR;

		output PRESET,PADDR,PWRITE,PSEL,PENABLE,PWDATA;

		//$display("******************");  ERROR = near "$display": syntax error, unexpected SYSTEM_IDENTIFIER, expecting "SystemVerilog keyword 'property'" or "SystemVerilog keyword 'sequence'" or let.

	endclocking

  	clocking cb_monitor@(posedge PCLK);

		input  PREADY,PRDATA,PSLVERR;

		input  PRESET,PADDR,PWRITE,PSEL,PENABLE,PWDATA;

	endclocking
/*

//********************* assertions ********************************

//------------------------------------------------------------------------------------------------------------------------
// WHEN RESET IS ZERO WHAT IS THE STATUS OF THE SIGNALS
	sequence s1;

		$fell(PRESET) ##0 ((!PREADY)&&(!PSLVERR)&&(!PRDATA)&&(!PADDR)&&(!PWDATA)&&(!PWRITE)&&(!PSEL)&&(!PENABLE));

	endsequence

	property p1;

		//@(posedge PCLK) disable iff(PRESET) s1;

		@(posedge PCLK) disable iff(PRESET) ($fell(PRESET) |-> ((!PREADY)&&(!PSLVERR)&&(!PRDATA)&&(!PADDR)&&(!PWDATA)&&(!PWRITE)&&(!PSEL)&&(!PENABLE)));

	endproperty

	reset_check : assert property (p1)	$display($time,"-------------------------------------ASSERTED[RESET_CHECK]------------------------------") ;
								 else 	$display($time,"-----------------------------------NOT ASSERTED[RESET_CHECK]----------------------------");

//------------------------------------------------------------------------------------------------------------------------
	sequence s2;

		((PSEL)&&(!PENABLE)) ##1 ((PSEL)&&($rose(PENABLE))&&($rose(PREADY)));

	endsequence

	property p2;

		//@(posedge PCLK) disable iff((!PRESET)) s2;

		@(posedge PCLK) disable iff((!PRESET)) ((PSEL)&&(!PENABLE)) |=> ((PSEL)&&($rose(PENABLE))&&($rose(PREADY)));

	endproperty

	ready_check : assert property (p2) 	$display($time,"-------------------------------------ASSERTED[PREADY_CHECK]------------------------------") ;
						 	else 		$display($time,"-----------------------------------NOT ASSERTED[PREADY_CHECK]----------------------------");

//------------------------------------------------------------------------------------------------------------------------

	sequence s3;

		((PSEL) && (!PENABLE)) ##0 PWRITE ##1 PWRITE;

	endsequence 

	property p3;

		//@(posedge PCLK) disable iff((!PRESET)||((PSEL))&&(!PWRITE)||((PSEL)&&(PENABLE))||((!PSEL)&&(!PENABLE))||((!PSEL)&&(PENABLE))) s3;

		@(posedge PCLK) disable iff((!PRESET)) ((PSEL) && (!PENABLE)&&(PWRITE)) |=> ((PWRITE == $past(PWRITE))&&(PADDR == $past(PADDR))&&(PWDATA == $past(PWDATA)));

	endproperty

	property p4;

		@(posedge PCLK) disable iff((!PRESET)) (((PSEL) && (!PENABLE)&&(!PWRITE)) |=> ((PWRITE == $past(PWRITE))&&(PADDR == $past(PADDR))));

	endproperty

	consistance_check_during_writing : assert property (p3) 	$display($time,"-------------------------------------ASSERTED[CONSISTENT_CHECK_DURING_WRITE]------------------------------") ;
							 							else 	$display($time,"-----------------------------------NOT ASSERTED[CONSISTENT_CHECK_DURING_WRITE]----------------------------");

	consistance_check_during_read : assert property (p4) 	$display($time,"-------------------------------------ASSERTED[CONSISTENT_CHECK_DURING_READ]------------------------------") ;
							 						else 	$display($time,"-----------------------------------NOT ASSERTED[CONSISTENT_CHECK_DURING_READ]----------------------------");

//------------------------------------------------------------------------------------------------------------------------



	property p5;

		@(posedge PCLK) disable iff(!PRESET) ((PSEL && PENABLE)|->((PWRITE != $past(PWRITE))||(PADDR != $past(PADDR))||(PWDATA != $past(PWDATA)))|-> ($rose(PSLVERR)));

	endproperty

	slave_error_check: assert property (p5) 	$display($time,"-------------------------------------ASSERTED[SLAVE_ERROR_CHECK]------------------------------") ;
							 			else 	$warning($time,"-----------------------------------NOT ASSERTED[SLAVE_ERROR_CHECK]----------------------------");

							 			//else 	$fatal($time,"-----------------------------------NOT ASSERTED[SLAVE_ERROR_CHECK]----------------------------");
							 			//else 	$error($time,"-----------------------------------NOT ASSERTED[SLAVE_ERROR_CHECK]----------------------------");
							 			//else 	$info($time,"-----------------------------------NOT ASSERTED[SLAVE_ERROR_CHECK]----------------------------");
							 			//else 	$display($time,"-----------------------------------NOT ASSERTED[SLAVE_ERROR_CHECK]----------------------------");

//------------------------------------------------------------------------------------------------------------------------

//------------------------------------------------------------------------------------------------------------------------

//------------------------------------------------------------------------------------------------------------------------

//------------------------------------------------------------------------------------------------------------------------
*/

endinterface

