if (!surface_exists(surf)) {
	surf = surface_create(640, 480);
	surface_set_target(surf);
	draw_clear_alpha(c_black, 1);
	gpu_set_colourwriteenable(true, true, true, false);
	shader_replace_simple_set_hook(51);
	draw_surface(application_surface, 0, 0);
	shader_replace_simple_reset_hook();
	gpu_set_colourwriteenable(true, true, true, true);
	surface_reset_target();
}

draw_surface_ext(surf, x, y, 1, 1, 0, image_blend, image_alpha);
