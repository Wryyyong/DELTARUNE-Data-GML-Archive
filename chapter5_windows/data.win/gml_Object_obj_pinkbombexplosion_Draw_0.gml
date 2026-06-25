if (has_drawn == 0) {
	with (obj_pinkbombexplosion)
		draw_sprite_ext(sprite_index, floor(image_index) - (image_number / 2), x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

	with (obj_pinkbombexplosion) {
		draw_sprite_ext(sprite_index, floor(image_index), x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
		has_drawn = 1;
	}
}
