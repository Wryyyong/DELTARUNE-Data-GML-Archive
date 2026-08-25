shader_replace_simple_set_hook(62);

with (obj_regularbullet) {
	if (!visible && sprite_index == spr_scissor_bullet_big)
		draw_self();
}

shader_replace_simple_reset_hook();
