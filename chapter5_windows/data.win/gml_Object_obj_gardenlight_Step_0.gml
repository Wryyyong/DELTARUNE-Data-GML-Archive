if (follow != -4) {
	x = follow.bbox_left + (follow.sprite_width / 2);
	y = follow.bbox_bottom;
}

if (fade_state == 1 && opacity_value < 1)
	opacity_value += 0.05;
else if (fade_state == 2 && opacity_value > 0)
	opacity_value -= 0.05;
