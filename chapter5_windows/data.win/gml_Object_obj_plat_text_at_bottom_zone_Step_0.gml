if (place_meeting(x, y, obj_plat_player)) {
	with (obj_dialoguer_plat)
		nextside = 1;

	was_meeting = true;
} else if (was_meeting) {
	was_meeting = false;

	with (obj_dialoguer_plat)
		nextside = 0;
}
