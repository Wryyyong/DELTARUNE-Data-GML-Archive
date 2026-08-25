if (!visible)
	exit;

with (back_marker) {
	if (instance_exists(obj_plat_player) && obj_plat_player.depth > 2000)
		depth = obj_plat_player.depth + 40;

	scr_spritematch(other);
	image_index = 1;
	x = other.x;
	y = other.y;
	visible = other.visible;

	if ((other.timer % 4) == 0 && !other.is_culled)
		scr_afterimage().image_alpha = 0.4;
}

if ((timer % 4) == 0 && !is_culled)
	scr_afterimage().image_alpha = 0.4;
