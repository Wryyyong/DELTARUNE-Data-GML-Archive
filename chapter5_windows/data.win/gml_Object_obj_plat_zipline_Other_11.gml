if (!can_reset)
	exit;

can_reset = false;

with (chain) {
	scr_lerpvar("x", x, other.x + other.sprite_width, 15, 3, "out");
	scr_lerpvar("y", y, other.y - other.sprite_height, 15, 3, "out");
}

if (chain != -4 && chain._actsu != -4 && chain._actsu.active) {
	with (obj_plat_follower) {
		if (name == "ralsei")
			drop_off_platform_mode(true);
	}
}
