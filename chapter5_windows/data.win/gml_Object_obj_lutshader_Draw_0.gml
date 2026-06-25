var _cx = camera_get_view_x(view_camera[0]);
var _cy = camera_get_view_y(view_camera[0]);
var _sw = 640;
var _sh = 480;

if (screenshot_mode) {
	_sw = room_width;
	_sh = room_height;
}

if (!surface_exists(lut_surf))
	lut_surf = surface_create(_sw, _sh);

surface_set_target(lut_surf);
draw_clear_alpha(c_black, 0);
shader_replace_simple_set_hook(14);
shader_set_uniform_f(u_strength, strength);
texture_set_stage(u_texture, lut_texture);
draw_surface(application_surface, 0, 0);
shader_replace_simple_reset_hook();
surface_reset_target();
var scale = (2 - (global.darkzone == 0)) / 2;

if (screenshot_mode)
	scale = 1;

draw_surface_ext(lut_surf, _cx, _cy, scale, scale, 0, c_white, 1);
