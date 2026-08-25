if (!init)
	init = true;

if (!staying) {
	if (place_meeting(x, y, obj_plat_player)) {
		staying = true;

		with (obj_plat_camera)
			add_extra_target(other.target_ids);
	}
} else if (!place_meeting(x, y, obj_plat_player)) {
	staying = false;

	with (obj_plat_camera)
		remove_extra_target(other.target_ids);
}
