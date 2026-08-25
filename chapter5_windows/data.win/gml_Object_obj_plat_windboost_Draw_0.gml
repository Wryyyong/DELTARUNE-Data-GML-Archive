draw_set_blend_mode(bm_add);
shader_replace_simple_set_hook(40);

if (severe) {
	if (!global.pause_plat)
		speed *= 1.05;
}

shader_set_uniform_f(i_wave, timer * 0.1, 0.0025, 15005.5);
shader_set_uniform_f(i_wave_mod, timer * 0.1, timerend * 0.01, -0.01);
draw_self();
shader_replace_simple_reset_hook();
draw_set_blend_mode(bm_normal);
