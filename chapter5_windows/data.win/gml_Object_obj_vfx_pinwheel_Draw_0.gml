var _sw = surface_get_width(application_surface);
var _sh = surface_get_height(application_surface);

if (!surface_exists(surf))
	surf = surface_create(320, 240);

surface_set_target(surf);
shader_replace_simple_set_hook(shader);
shader_set_uniform_f(u_time, time);
draw_clear_alpha(c_black, 0);
shader_set_uniform_f(u_angle, angle);
shader_set_uniform_f(u_wave, max(w1, 0));
shader_set_uniform_f(u_angle, angle + 120);
shader_set_uniform_f(u_wave, max(w2, 0));
shader_set_uniform_f(u_angle, angle + 240);
shader_set_uniform_f(u_wave, max(w3, 0));
shader_replace_simple_reset_hook();
surface_reset_target();
var _multiplier = (global.darkzone == 0) ? 0.5 : 1;
draw_surface_ext(surf, camerax(), cameray(), (_multiplier * _sw) / 320, (_multiplier * _sh) / 240, 0, c_white, 0.75);
