if (view_current == 0) {
	if (timer == 0) {
		scr_lerpvar("image_alpha", 0, 1, 3 / spd);
		scr_lerpvar("image_xscale", 2, 1, 4 / spd);
		scr_lerpvar("image_yscale", 0.1, 1.4, ceil(5 / spd));
	}

	if (image_yscale == 1.4) {
		scr_lerpvar("image_alpha", 1, 0, 4 / spd);
		scr_lerpvar("image_xscale", image_xscale, 2, 4 / spd);
		scr_lerpvar("image_yscale", image_yscale, 0.1, 4 / spd);
	}

	if (timer > 9)
		instance_destroy();

	timer += spd;
}

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * scale, image_yscale * scale, image_angle, image_blend, image_alpha);
