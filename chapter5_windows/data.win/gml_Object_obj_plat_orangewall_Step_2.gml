if (barrier_plat == -4)
	exit;

if (i_ex(obj_plat_player)) {
	if (!depth_set) {
		scr_plat_wallcast();
		depth += 24;
		depth_set = true;
		front_marker.depth = 600000;
	}
} else {
	depth_set = false;
	scr_depth();
	front_marker.depth = 600000;
}

with (barrier_ow)
	y = other.y + 40;

with (barrier_plat)
	y = other.y + 40;
