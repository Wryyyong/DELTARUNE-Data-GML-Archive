if (!init) {
	init = 1;

	if (global.plot >= 400) {
		with (obj_doorAny) {
			if (doorRoom == room_dw_cliff_sethaqua_battle)
				doorFadeMusic = 1;
		}
	}
}

if (con == 0 && scr_trigcheck("dw19") && global.interact == 0) {
	if (global.plot < 390) {
		with (obj_ch5_DW19)
			con = 0;
	}

	con = 1;
}
