if (view_current == 0) {
	timer++;

	if (timer == 1) {
		scr_lerpvar("image_alpha", 0, 1, 3);
		scr_lerpvar("image_xscale", 2, 1, 4);
		scr_lerpvar("image_yscale", 0.1, 1.4, 5);
	}

	if (timer == 6) {
		scr_lerpvar("image_alpha", 1, 0, 4);
		scr_lerpvar("image_xscale", image_xscale, 2, 4);
		scr_lerpvar("image_yscale", image_yscale, 0.1, 4);
	}

	if (timer > 9)
		instance_destroy();
}

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * scale, image_yscale * scale, image_angle, image_blend, image_alpha);
