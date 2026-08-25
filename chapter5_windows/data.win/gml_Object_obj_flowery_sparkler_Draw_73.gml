if (debug) {
	draw_sprite_ext(spr_pixel_white, 0, x, y - 4, 0.5, 2.5, 0, c_red, 1);
	draw_sprite_ext(spr_pixel_white, 0, x - 4, y, 2.5, 0.5, 0, c_red, 1);
	draw_set_font(fnt_small);
	draw_text_outline(x - xoffset - 10, y - yoffset, sprite_get_name(sprite));
}
