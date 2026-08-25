if (!init)
	init = 1;

if (con == 0 && scr_trigcheck("cut1")) {
	if (global.plot < 282) {
		with (obj_ch5_DW08) {
			con = 0;
			global.interact = 1;
		}
	}

	con = 1;
}
