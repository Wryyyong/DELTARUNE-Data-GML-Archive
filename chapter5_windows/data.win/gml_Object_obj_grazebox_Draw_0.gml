if (i_ex(obj_heart))
	x_offset = obj_heart.x_offset;

if (grazetimer > 0) {
	draw_sprite_ext(sprite_index, 0, x + x_offset, y, 1, 1, angle, c_white, grazetimer / 6);
	draw_sprite_ext(sprite_index, 3, x + x_offset, y, 1, 1, angle, c_white, (grazetimer / 6) - 0.2);

	if (image_xscale > 1) {
		draw_sprite_ext(sprite_index, 0, x + x_offset, y, image_xscale, image_yscale, angle, c_white, grazetimer / 6);
		draw_sprite_ext(sprite_index, 3, x + x_offset, y, image_xscale, image_yscale, angle, c_white, (grazetimer / 6) - 0.2);
	}
}

grazetimer -= 1;
