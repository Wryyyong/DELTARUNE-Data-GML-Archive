con = -1;
customcon = 0;
_readable = instance_create(1102, 86, obj_readable_room1);

with (_readable)
	extflag = "napstablook_door";

show_convo = function(arg0) {
	switch (arg0) {
		case "napstablook_door":
			with (_readable)
				myinteract = 0;

			if (scr_tenna_alt_plot()) {
				con = 10;

				if (scr_flag_get(1755) >= 8)
					con = 15;
			} else {
				con = 20;

				if (scr_flag_get(1756) > 0)
					con = 28;
			}

			break;
	}
};
