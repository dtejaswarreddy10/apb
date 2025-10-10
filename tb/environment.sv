// why we are using the classes for verification

class environment;

	mailbox h_gen_dir_mbox,h_self_mbox,h_duv_mbox;

	virtual inter_face h_intf;

	generator h_gen;

	driver h_dir;

	input_monitor h_in_mon;

	output_monitor h_op_mon;

	scoreboard h_score;

	coverage h_cov;

	function new(virtual inter_face h_intf);

		this.h_intf    = h_intf;

		h_gen_dir_mbox = new;

		h_self_mbox    = new;

		h_duv_mbox     = new;

		h_gen          = new(h_gen_dir_mbox);

		h_dir          = new(h_intf,h_gen_dir_mbox);

		h_in_mon       = new(h_intf,h_self_mbox);

		h_op_mon       = new(h_intf,h_duv_mbox);

		h_score        = new(h_self_mbox,h_duv_mbox);

		h_cov          = new(h_intf);

		$display($time," ******* MEMORY IS CREATED FOR THE ENVIRONMENT CLASS *******");

	endfunction

	task run();

		//h_gen.basic_case();

		fork
			
			begin

			//	h_gen.basic_case();
/*
				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,1,0);
				h_gen.input_combinations(1,1,1,1);
				wait(h_intf.cb_driver.PREADY == 1);
				//wait(h_intf.PREADY == 0);
				h_gen.input_combinations(1,1,0,0);

				h_gen.input_combinations(1,0,0,0);
				h_gen.input_combinations(1,0,1,0);
				h_gen.input_combinations(1,0,1,1);
				wait(h_intf.cb_driver.PREADY == 1);
				//wait(h_intf.PREADY == 0);
				h_gen.input_combinations(1,0,0,0);

				end
*/
/*
				h_gen.reset_test();

//-------------------------

				h_gen.no_reset_single_write_test();

				h_gen.no_reset_single_read_test();

				h_gen.no_reset_multiple_write_test();

				h_gen.no_reset_multiple_read_test();

				h_gen.no_reset_write_read_test();

				h_gen.no_reset_read_write_test();

				h_gen.no_reset_multiple_write_read_test();

				h_gen.no_reset_multiple_read_write_test();

//-------------------------

				h_gen.reset_single_write_test();

				h_gen.reset_single_read_test();

				h_gen.reset_multiple_write_test();

				h_gen.reset_multiple_read_test();

				h_gen.reset_write_read_test();

				h_gen.reset_read_write_test();

				h_gen.reset_multiple_write_read_test();

				h_gen.reset_multiple_read_write_test();

//---------------------------

				h_gen.reset_active_single_write_test();

				h_gen.reset_active_single_read_test();

				h_gen.reset_active_multiple_write_test();

				h_gen.reset_active_multiple_read_test();

				h_gen.reset_active_write_read_test();

				h_gen.reset_active_read_write_test();

				h_gen.reset_active_multiple_write_read_test();

				h_gen.reset_active_multiple_read_write_test();

//------------------------------

				h_gen.slave_error_with_address_change_during_write_test();

				h_gen.no_reset_single_read_test();

				h_gen.slave_error_with_write_data_change_during_write_test();

				h_gen.slave_error_with_write_signal_change_during_write_test();

				h_gen.slave_error_with_address_change_during_read_test();

				h_gen.no_slave_error_with_write_data_change_during_read_test();

				h_gen.slave_error_with_write_signal_change_during_read_test();

				h_gen.slave_error_with_address_change_during_write_read_test();

				h_gen.slave_error_with_write_data_change_during_write_read_test();

				h_gen.slave_error_with_write_signal_change_during_write_read_test();

				h_gen.slave_error_with_address_change_during_read_write_test();

				h_gen.slave_error_with_write_data_change_during_read_write_test();

				h_gen.slave_error_with_write_signal_change_during_read_write_test();

//----------------------------------------------------------------

				h_gen.ADDRESS_GREATER_THAN_LOCATIONS_DURING_WRITE_TEST();

				h_gen.ADDRESS_GREATER_THAN_LOCATIONS_DURING_READ_TEST();


//---------------------------------------------------------------------------------------

				//*** SETUP_STATE_WRONG_SIGNALS_TEST_1***

				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,1,1);
				h_gen.input_combinations(1,1,0,0);


				//*** SETUP_STATE_WRONG_SIGNALS_TEST_2***

				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,0,1);
				h_gen.input_combinations(1,1,1,1);
				h_gen.input_combinations(1,1,0,0);


				//*** SETUP_STATE_WRONG_SIGNALS_TEST_3***

				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,1,1);
				h_gen.input_combinations(1,1,1,1);
				h_gen.input_combinations(1,1,0,0);


				//*** ACCESS_STATE_WRONG_SIGNALS_TEST_1***

				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,1,0);
				h_gen.input_combinations(1,1,1,0);
				h_gen.input_combinations(1,1,0,0);


				//*** ACCESS_STATE_WRONG_SIGNALS_TEST_2***

				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,1,0);
				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,0,0);


				//*** ACCESS_STATE_WRONG_SIGNALS_TEST_3***

				h_gen.input_combinations(1,1,0,0);
				h_gen.input_combinations(1,1,1,0);
				h_gen.input_combinations(1,1,0,1);
				h_gen.input_combinations(1,1,0,0);
*/
				// *** sequence_address_up_write_read_test *****


				for (int i =0;i<=32;i++) begin

					h_gen.consequtive_address(1,i,1,1,0);
					h_gen.consequtive_address(1,i,1,1,1);
					h_gen.consequtive_address(1,i,0,1,0);
					h_gen.consequtive_address(1,i,0,1,1);

				end
/*
				// *** sequence_address_down_write_read_test *****

				for (int i = 32;i>=0;i--) begin

					h_gen.consequtive_address(1,i,1,1,0);
					h_gen.consequtive_address(1,i,1,1,1);
					h_gen.consequtive_address(1,i,0,1,0);
					h_gen.consequtive_address(1,i,0,1,1);

				end

				// *** sequence_even_address_up_write_read_test *****


				for (int i =0;i<=32;i++) begin

					if(i%2==0) begin

						h_gen.consequtive_address(1,i,1,1,0);
						h_gen.consequtive_address(1,i,1,1,1);
						h_gen.consequtive_address(1,i,0,1,0);
						h_gen.consequtive_address(1,i,0,1,1);

					end

				end

				// *** sequence_even_address_down_write_read_test *****


				for (int i = 32;i>=0;i--) begin

					if(i%2==0) begin

						h_gen.consequtive_address(1,i,1,1,0);
						h_gen.consequtive_address(1,i,1,1,1);
						h_gen.consequtive_address(1,i,0,1,0);
						h_gen.consequtive_address(1,i,0,1,1);

					end

				end

				// *** sequence_odd_address_up_write_read_test *****

				for (int i = 0;i<=32;i++) begin

					if(!(i%2==0)) begin

						h_gen.consequtive_address(1,i,1,1,0);
						h_gen.consequtive_address(1,i,1,1,1);
						h_gen.consequtive_address(1,i,0,1,0);
						h_gen.consequtive_address(1,i,0,1,1);

					end

				end



				// *** sequence_odd_address_down_write_read_test *****

				for (int i = 32;i>=0;i--) begin

					if(!(i%2==0)) begin

						h_gen.consequtive_address(1,i,1,1,0);
						h_gen.consequtive_address(1,i,1,1,1);
						h_gen.consequtive_address(1,i,0,1,0);
						h_gen.consequtive_address(1,i,0,1,1);

					end

				end

*/

			end       

            h_dir.run();

			h_in_mon.run();

			h_op_mon.run();

			h_score.run();

			h_cov.run();
			
		join


	endtask


endclass

