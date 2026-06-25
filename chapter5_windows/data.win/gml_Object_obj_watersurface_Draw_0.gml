if (!surface_exists(surf))
	generate_surface();

surface_set_target(surf);
draw_clear_alpha(c_black, 1);
shader_replace_simple_set_hook(31);
shader_set_uniform_f(u_time, time);
shader_set_uniform_f(u_texel, tw, th);
shader_set_uniform_f(u_freq, max(0.3, 0.8 - (disruption * 5)));
shader_set_uniform_f(u_amp, 2 * disruption);
shader_set_uniform_f(u_col, cl_red, cl_green, cl_blue);
draw_surface_ext(application_surface, -x / 2, -y / 2, 0.5, 0.5, 0, c_white, 1);
gpu_set_blendmode(bm_normal);
shader_replace_simple_reset_hook();
surface_reset_target();
d_rectangle(x, y, bbox_right, bbox_bottom, false);
draw_surface_ext(surf, x + camerax(), y + cameray(), 2, 2, 0, c_white, 1);
