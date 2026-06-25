if (!surface_exists(surface_effect))
	surface_effect = surface_create(256, 256);

surface_set_target(surface_effect);
draw_clear_alpha(c_black, 0);
draw_set_color(c_white);
d_circle(128, 128, life_time * 6, false);

if (life_time > 10) {
	gpu_set_blendmode(bm_subtract);
	gpu_set_colorwriteenable(0, 0, 0, 1);
	d_circle(128, 128, (life_time - 10) * 6, false);
	gpu_set_blendmode(bm_normal);
	gpu_set_colorwriteenable(1, 1, 1, 1);
}

surface_reset_target();
