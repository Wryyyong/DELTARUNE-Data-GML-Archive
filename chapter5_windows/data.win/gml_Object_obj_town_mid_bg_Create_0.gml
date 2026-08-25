_surface = -4;
_bgtile_sprite = -4;

clean_up = function() {
	if (surface_exists(_surface))
		surface_free(_surface);

	if (sprite_exists(_bgtile_sprite))
		sprite_delete(_bgtile_sprite);
};
