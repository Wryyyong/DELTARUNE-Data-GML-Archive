if (!sprite_exists(_bgtile_sprite)) {
	if (!surface_exists(_surface))
		_surface = surface_create(camera_get_view_width(0), camera_get_view_height(0));

	surface_set_target(_surface);
	draw_clear_alpha(c_black, 0);
	draw_set_color(c_white);
	draw_sprite_part_ext(bg_towntiles, 0, 0, 520, 60, 20, 0, 0, 1, 1, c_white, 1);
	surface_reset_target();
	_bgtile_sprite = sprite_create_from_surface(_surface, 0, 0, 60, 20, false, true, 0, 0);
	surface_free(_surface);
} else {
	draw_sprite_tiled(_bgtile_sprite, 0, 0, 0);
}
