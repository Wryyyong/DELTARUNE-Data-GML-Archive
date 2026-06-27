for (var i = 0; i < array_length(tower_surface); i++) {
	if (surface_exists(tower_surface[i]))
		surface_free(tower_surface[i]);
}

if (surface_exists(tower_back))
	surface_free(tower_back);

if (surface_exists(tower_front))
	surface_free(tower_front);

if (surface_exists(final_surface))
	surface_free(final_surface);
