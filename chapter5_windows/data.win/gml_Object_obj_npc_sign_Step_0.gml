if (myinteract == 3 && skip == 0) {
	if (!d_ex()) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;

		if (doafter != 0)
			docon = 1;
	}
}

if (docon == 1 && !d_ex()) {
	if (i_ex(obj_dw_garden_easycardsuit)) {
		if (read == 1 && global.flag[1301] == 0) {
			with (obj_dw_garden_easycardsuit)
				con = 0;
		}

		doafter = 0;
		docon = 0;
	}

	if (i_ex(obj_dw_garden_artstudio)) {
		if (read == 1 && global.flag[1312] == 0) {
			global.flag[1312] = 1;

			with (obj_dw_garden_artstudio)
				con = 0;
		}

		doafter = 0;
		docon = 0;
	}
}
