if (bluramt > 0) {
	var u_tex_size = shader_get_uniform(blurshader, "texture_size");
	var u_blur_radius = shader_get_uniform(blurshader, "blur_radius");

	if (!surface_exists(blursurf))
		blursurf = surface_create(640, 480);

	surface_set_target(blursurf);
	draw_clear(c_black);
	draw_surface(application_surface, 0, 0);
	surface_reset_target();
	shader_replace_simple_set_hook(blurshader);
	shader_set_uniform_f(u_tex_size, 640, 480);
	shader_set_uniform_f(u_blur_radius, floor(bluramt));
	draw_surface(blursurf, camerax(), cameray());
	shader_replace_simple_reset_hook();
}
