
class test;

	environment h_env;

	//virtual inter_face h_intf;

	function new(virtual inter_face h_intf);

		//this.h_intf = h_intf;

		h_env = new(h_intf);

		$display($time," ******* MEMORY IS CREATED FOR THE TEST CLASS *******");

	endfunction

	task run();

		h_env.run();

	endtask


endclass
