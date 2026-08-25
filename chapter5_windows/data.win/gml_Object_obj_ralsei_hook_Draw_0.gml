if (instance_exists(owner) && variable_instance_exists(owner.id, "__grayscalefade")) {
	shader_replace_simple_set_hook(10);
	shader_set_uniform_f(owner.__grayscalefade, clamp01(owner.hp / owner.__max_hp));
	draw_self();
	shader_replace_simple_reset_hook();
} else {
	draw_self();
}
