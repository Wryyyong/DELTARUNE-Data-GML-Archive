if (!instance_exists(daddy))
	exit;

var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);
var _sunx_offset = 200;
var _sun_y = 1;
var _extra_y = 0;
var _suncol = 16777215;
var horizon_offset_default = 266;
var horizon_offset_platform = 0;

if (!simple) {
	_extra_y = daddy.extra_y_offset;
	horizon_offset_default = daddy.horizon_offset_default;
	horizon_offset_platform = daddy.horizon_offset_platswap;
	_sunx_offset = daddy.sunx * 200;
	_sun_y = daddy.suny;
	_suncol = daddy.sun_colour;
}

var _plat_scale = array_get(scr_platswap_yscale(), 0);

with (obj_parallax_cliffs_sunlayer)
	event_user(0);

if (layer_alpha[2] || layer_alpha[3]) {
	if (!simple)
		activate_shader();

	draw_lay(2, camx, camy, _sunx_offset, _extra_y, _plat_scale, horizon_offset_default, horizon_offset_platform);
	draw_lay(3, camx, camy, _sunx_offset, _extra_y, _plat_scale, horizon_offset_default, horizon_offset_platform);

	if (!simple)
		shader_replace_simple_reset_hook();
}
