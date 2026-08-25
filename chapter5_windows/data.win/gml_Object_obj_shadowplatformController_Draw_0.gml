shader_replace_simple_set_hook(59);
texture_set_stage(u_texture, texture_lines);
shader_set_uniform_f(u_time, (get_timer() / 1000000) * 120);
shader_set_uniform_f(u_speed, 0.25, 0);
shader_set_uniform_f(u_uvs, s_uvs[0], s_uvs[1], s_uvs[2] - s_uvs[0], s_uvs[3] - s_uvs[1]);

for (var i = 0; i < array_length(shape); i++) {
	var sh = shape[i];
	var ww = sprite_get_width(sh.sprite_index);
	var hh = sprite_get_height(sh.sprite_index);
	var xx = loc.x + (sh.x * 40);
	var yy = loc.y + (sh.y * 40);
	draw_sprite_ext(sh.sprite_index, 0, xx, yy, 1, 1, 0, c_gray, 0.3);

	if (using == i && instance_exists(obj_mainchara)) {
		draw_set_alpha(0.5);
		draw_set_color(c_white);
		d_rectangle(xx - (0.5 * ww), yy - (0.5 * hh), (xx + (0.5 * ww)) - 2, (yy + (0.5 * hh)) - 1, 1);
		draw_set_alpha(1);
	}
}

shader_replace_simple_reset_hook();
