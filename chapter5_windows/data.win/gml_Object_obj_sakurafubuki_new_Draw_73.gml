if (view_current == 1)
	shader_replace_simple_reset_hook();
else if (surface_exists(surf_view1))
	draw_surface(surf_view1, camerax(), cameray());
