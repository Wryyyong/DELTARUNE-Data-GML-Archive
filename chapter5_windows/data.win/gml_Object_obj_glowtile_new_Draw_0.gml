if (sprite_index == spr_glowtile_on_w) {
	shader_replace_simple_set_hook(39);
	texture_set_stage(u_texture, texture_rainbow);
	shader_set_uniform_f(u_time, (get_timer() / 1000000) * 120);
	draw_self();
	shader_replace_simple_reset_hook();
} else {
	draw_self();
}
