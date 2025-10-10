class coverage;

	virtual inter_face h_intf;


	covergroup cov_group;

      	c1_preset:coverpoint h_intf.PRESET{ 

											bins a1  = {0};

											bins a2  = {1};

											bins a3  = (0=>0);

											bins a4  = (0=>1);

											bins a5  = (1=>0);

											bins a6  = (1=>1);

											bins a7  = (0=>0=>0);

											bins a8  = (0=>0=>1);

											bins a9  = (0=>1=>0);

											bins a10 = (0=>1=>1);

											bins a11 = (1=>0=>0);

											bins a12 = (1=>0=>1);

											bins a13 = (1=>1=>0);

											bins a14 = (1=>1=>1);}

		c2_pwrite:coverpoint h_intf.PWRITE  {

											bins b1 = {0};

											bins b2 = {1};

											bins b3  = (0=>0);

											bins b4  = (0=>1);

											bins b5  = (1=>0);

											bins b6  = (1=>1);

											bins b7  = (0=>0=>0);

											bins b8  = (0=>0=>1);

											bins b9  = (0=>1=>0);

											bins b10 = (0=>1=>1);

											bins b11 = (1=>0=>0);

											bins b12 = (1=>0=>1);

											bins b13 = (1=>1=>0);

											bins b14 = (1=>1=>1);}

		c3_psel:coverpoint h_intf.PSEL {

											bins c1 = {0};

											bins c2 = {1};

											bins c3  = (0=>0);

											bins c4  = (0=>1);

											bins c5  = (1=>0);

											bins c6  = (1=>1);

											bins c7  = (0=>0=>0);

											bins c8  = (0=>0=>1);

											bins c9  = (0=>1=>0);

											bins c10 = (0=>1=>1);

											bins c11 = (1=>0=>0);

											bins c12 = (1=>0=>1);

											bins c13 = (1=>1=>0);

											bins c14 = (1=>1=>1);}

		c4_penable:coverpoint h_intf.PENABLE {

											bins d1 = {0};

											bins d2 = {1};

											bins d3  = (0=>0);

											bins d4  = (0=>1);

											bins d5  = (1=>0);

											bins d6  = (1=>1);

											bins d7  = (0=>0=>0);

											bins d8  = (0=>0=>1);

											bins d9  = (0=>1=>0);

											bins d10 = (0=>1=>1);

											bins d11 = (1=>0=>0);

											bins d12 = (1=>0=>1);

											bins d13 = (1=>1=>0);

											bins d14 = (1=>1=>1);}

		c5_paddr:coverpoint h_intf.PADDR iff (h_intf.PRESET && h_intf.PSEL ) {bins e[] = {[0:32]};

																								bins seq = (0[*4]=>1[*4]=>2[*4]=>3[*4]=>4[*4]=>5[*4]=>6[*4]=>7[*4]=>8[*4]=>9[*4]=>10[*4]=>11[*4]=>12[*4]=>13[*4]=>14[*4]=>15[*4]=>16[*4]=>17[*4]=>18[*4]=>19[*4]=>20[*4]=>21[*4]=>22[*4]=>23[*4]=>24[*4]=>25[*4]=>26[*4]=>27[*4]=>28[*4]=>29[*4]=>30[*4]=>31[*4]=>32[*4]);

																								bins seq2 = (32[*4]=>31[*4]=>30[*4]=>29[*4]=>28[*4]=>27[*4]=>26[*4]=>25[*4]=>24[*4]=>23[*4]=>22[*4]=>21[*4]=>20[*4]=>19[*4]=>18[*4]=>17[*4]=>16[*4]=>15[*4]=>14[*4]=>13[*4]=>12[*4]=>11[*4]=>10[*4]=>9[*4]=>8[*4]=>7[*4]=>6[*4]=>5[*4]=>4[*4]=>3[*4]=>2[*4]=>1[*4]=>0[*4]);																									

																								bins seq3 = (0[*4]=>2[*4]=>4[*4]=>6[*4]=>8[*4]=>10[*4]=>12[*4]=>14[*4]=>16[*4]=>18[*4]=>20[*4]=>22[*4]=>24[*4]=>26[*4]=>28[*4]=>30[*4]=>32[*4]);

																								bins seq4 = (32[*4]=>30[*4]=>28[*4]=>26[*4]=>24[*4]=>22[*4]=>20[*4]=>18[*4]=>16[*4]=>14[*4]=>12[*4]=>10[*4]=>8[*4]=>6[*4]=>4[*4]=>2[*4]=>0[*4]);

																								bins seq5 = (1[*4]=>3[*4]=>5[*4]=>7[*4]=>9[*4]=>11[*4]=>13[*4]=>15[*4]=>17[*4]=>19[*4]=>21[*4]=>23[*4]=>25[*4]=>27[*4]=>29[*4]=>31[*4]);

																								bins seq6 = (31[*4]=>29[*4]=>27[*4]=>25[*4]=>23[*4]=>21[*4]=>19[*4]=>17[*4]=>15[*4]=>13[*4]=>11[*4]=>9[*4]=>7[*4]=>5[*4]=>3[*4]=>1[*4]); 
}

		//c7_pwdata:coverpoint h_intf.PWDATA iff (h_intf.PRESET && h_intf.PSEL && h_intf.PENABLE ) {bins f[] = {[0:4294967295]};}

		c7_pwdata:coverpoint h_intf.PWDATA iff (h_intf.PRESET && h_intf.PSEL && h_intf.PENABLE ) {bins f[10] = {[0         : 429496729],
																												[429496730 : 858993459],
																												[858993460 : 1288490188],
																												[1288490189: 1717986918 ],
																												[1717986919: 2147483647],
																												[2147483648: 2576980377 ],
																												[2576980378: 3006477106],
																												[3006477107: 3435973836 ],
																												[3435973837: 3865470565],
																												[3865470566: 4294967295]};}

		c8_preset_x_pwrite:cross h_intf.PRESET,h_intf.PWRITE;

		c9_preset_x_psel:cross h_intf.PRESET,h_intf.PSEL;

		c10_preset_x_penable:cross h_intf.PRESET, h_intf.PENABLE;

		c11_pwrite_x_psel:cross h_intf.PWRITE,h_intf.PSEL iff (h_intf.PRESET);

		c12_pwrite_penable:cross h_intf.PWRITE, h_intf.PENABLE iff (h_intf.PRESET);

//		c131_psel_x_penable:cross h_intf.PSEL,h_intf.PENABLE;

		c13_psel_x_penable:cross c3_psel,c4_penable iff (h_intf.PRESET){

														ignore_bins ign_one = binsof (c3_psel.c14) && binsof(c4_penable);

														ignore_bins ign_two = binsof (c3_psel) && binsof(c4_penable.d14);
														
														/*illegal_bins ill_one = binsof (c3_psel.c1) && binsof(c4_penable.d2);*/}

		c14_preset_x_pwrite_x_psel:cross h_intf.PRESET,h_intf.PWRITE,h_intf.PSEL iff (h_intf.PRESET);

		c15_preset_x_pwrite_x_penable:cross h_intf.PRESET,h_intf.PWRITE, h_intf.PENABLE iff (h_intf.PRESET);

//		c161_preset_x_psel_x_penable:cross h_intf.PRESET,h_intf.PSEL,h_intf.PENABLE;

		c16_preset_x_psel_x_penable:cross c1_preset,c3_psel,c4_penable iff (h_intf.PRESET){

														ignore_bins ign_3 = binsof (c1_preset) && binsof (c3_psel.c14) && binsof(c4_penable);

														ignore_bins ign_4 = binsof (c1_preset) && binsof (c3_psel) && binsof(c4_penable.d14);

														/*illegal_bins ill_two = binsof (c1_preset) && binsof (c3_psel.c1) && binsof(c4_penable.d2);*/ }

//		c171_pwrite_x_psel_penable:cross h_intf.PWRITE,h_intf.PSEL,h_intf.PENABLE;

		c17_pwrite_x_psel_penable:cross c2_pwrite,c3_psel,c4_penable iff (h_intf.PRESET){

														ignore_bins ign_5 = binsof (c2_pwrite) && binsof (c3_psel.c14) && binsof(c4_penable);

														ignore_bins ign_6 = binsof (c2_pwrite) && binsof (c3_psel) && binsof(c4_penable.d14);

														/*illegal_bins ill_three = binsof (c2_pwrite) && binsof (c3_psel.c1) && binsof(c4_penable.d2);*/ }

//		c181_preset_x_pwrite_x_psel_x_penable:cross h_intf.PRESET,h_intf.PWRITE,h_intf.PSEL,h_intf.PENABLE;

		c18_preset_x_pwrite_x_psel_x_penable:cross c1_preset,c2_pwrite,c3_psel,c4_penable iff (h_intf.PRESET){

														ignore_bins ign_7 = binsof (c1_preset) && binsof (c2_pwrite) && binsof (c3_psel.c14) && binsof(c4_penable);

														ignore_bins ign_8 = binsof (c1_preset) && binsof (c2_pwrite) && binsof (c3_psel) && binsof(c4_penable.d14);

														/*illegal_bins ill_four = binsof (c1_preset) && binsof (c2_pwrite) && binsof (c3_psel.c1) && binsof(c4_penable.d2);*/}
		
	endgroup


	function new(virtual inter_face h_intf);

		this.h_intf = h_intf;

		cov_group   = new();

	endfunction



	task run();

		forever@(h_intf.cb_driver) begin
          
        //forever@(h_intf.cb_monitor) begin

			cov_group.sample();

			$display($time,"coverage == %f",cov_group.get_coverage());

		end

	endtask

endclass

