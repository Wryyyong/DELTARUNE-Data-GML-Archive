function shader_replace_simple_reset_hook() {
	shader_reset();
	shader_replace_simple_sync(-1);
}

function shader_replace_simple_set_hook() {
	shader_set(argument0);
	shader_replace_simple_sync(argument0);
}

function shader_replace_simple_macros() {
}
