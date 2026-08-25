draw_sprite_ext(spr_shop_ch5_bg, 0, 0, 0, 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_shop_ch5_01, _bg_speed, 81, 52, 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_shop_ch5_02, _bg_speed, 370, 0, 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_shop_ch5_03, _bg_speed, 499, 0, 2, 2, 0, c_white, 1);

if (!surface_exists(_sunsurf))
	_sunsurf = surface_create(200, 150);

var sun = self;
surface_set_target(_sunsurf);
draw_clear_alpha(c_white, 0);
shader_replace_simple_set_hook(3);
shader_set_uniform_f(i2_height, 0);
shader_set_uniform_f(i2_blend, 1);
shader_set_uniform_f(i2_wave, floor(_bg_speed * 2) * 0.5, 0.00035, 1505.5);

for (var i = 0; i < array_length(sun_glow_markers); i++) {
	with (sun_glow_markers[i]) {
		x = 100;
		y = 75;
		draw_self();
	}
}

draw_sprite(spr_shop_ch5_05, 0, 100, 75);
shader_replace_simple_reset_hook();
surface_reset_target();
draw_surface_ext(_sunsurf, 140, 30, 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_shop_ch5_04, _bg_speed, 286, 170, 2, 2, 0, c_white, 1);

if (_beat)
	draw_sprite_ext(spr_shop_ch5_06, _bg_speed, 208, 176, 2, 2, 0, c_white, 1);

if (_overlay_active) {
	if (global.flag[20] == 3) {
		if (_overlay_alpha > 0)
			_overlay_alpha = scr_movetowards(_overlay_alpha, 0, 0.08);
		else
			_overlay_active = false;
	}

	draw_set_color(c_black);
	draw_set_alpha(_overlay_alpha);
	d_rectangle(0, 0, 80, 240);
	d_rectangle(208, 0, 640, 240);
	draw_set_alpha(1);
	draw_set_color(c_white);
}
