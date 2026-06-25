con = -1;
customcon = 0;

if (scr_sideb_active()) {
	if (global.tempflag[55] == 1) {
		global.interact = 1;

		with (obj_mainchara) {
			cutscene = 1;
			freeze = 1;
			visible = 0;
		}

		instance_destroy();
		exit;
	}
}
