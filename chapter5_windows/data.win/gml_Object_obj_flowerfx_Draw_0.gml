if (colored) {
	shader_replace_simple_set_hook(shader);
	draw_self_ext(2801);
	shader_replace_simple_reset_hook();
} else {
	draw_self();
}
