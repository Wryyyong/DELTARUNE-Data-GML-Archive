var scale = scr_platswap_yscale();
image_index = abs(scale[0]);

with (obj_dw_garden_hopschef) {
	if (hopgamecon > 0)
		other.darker = scr_approach(other.darker, 1, 0.1);
	else
		other.darker = scr_approach(other.darker, 0, 0.1);
}

image_blend = merge_color(c_white, c_black, 0.35 * darker);
