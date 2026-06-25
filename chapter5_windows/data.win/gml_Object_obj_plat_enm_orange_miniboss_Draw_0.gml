var xs = image_xscale;
var ys = image_yscale;
image_xscale *= xscale_mod;
image_yscale *= yscale_mod;

if (auraalph > 0) {
	var t = current_time * 0.035;
	shader_replace_simple_set_hook(18);
	shader_set_uniform_f(u_alpha, auraalph);
	shader_set_uniform_f(u_patternangle, 55);
	shader_set_uniform_f(u_patterncount, 3);
	shader_set_uniform_f(u_time, 0.033 * t, 0.333 + (0.333 * t), 0.666 + (0.333 * t));
	shader_set_uniform_f(u_holoangle, 0);
	scr_draw_outline(2, 8421504, auraalph);
	shader_replace_simple_reset_hook();
}

event_inherited();

if (auraalph > 0) {
	shader_replace_simple_set_hook(18);
	gpu_set_blendmode(bm_add);
	var blend = image_blend;
	var ia = image_alpha;
	image_blend = c_white;
	image_alpha = 0.7 - parallax_depth;
	draw_self();
	image_alpha = ia;
	image_blend = blend;
	gpu_set_blendmode(bm_normal);
	shader_replace_simple_reset_hook();
}

if (is_buffed) {
	var siner = buff_timer * 0.5;
	d3d_set_fog(true, c_red, 0, 1);
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, sin(siner / 3));
	d3d_set_fog(false, c_black, 0, 0);
}

image_xscale = xs;
image_yscale = ys;

if (remaining_combo > 0)
	scr_plat_draw_dizzy_effects(remaining_combo, remaining_combo_max);
