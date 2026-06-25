scr_get_vxy(0);
var _xx = camerax();
var _yy = cameray();

if (!global.pause_plat)
	timer += xspeed;

draw_set_blend_mode(bm_add);
shader_replace_simple_set_hook(7);
shader_set_uniform_f(u_time, timer * 0.0015);
draw_sprite_ext(sprite_index, 0, _xx, _yy, 1, 1, 0, image_blend, image_alpha * 0.5);
shader_set_uniform_f(u_time, 14.123553 + (timer * 0.0015));
draw_sprite_ext(sprite_index, 0, _xx, _yy + 360, 1, 1, 0, image_blend, image_alpha * 0.5);
shader_replace_simple_reset_hook();
draw_set_blend_mode(bm_normal);
xx += xspeed;
var _max = abs(sprite_width) * 6;

if (abs(xx) >= _max) {
	if (xx > 0)
		xx -= _max;
	else
		xx += _max;
}
