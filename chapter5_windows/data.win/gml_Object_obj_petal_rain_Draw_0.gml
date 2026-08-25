var num_particles = array_length(particle_data);

if (newest_first) {
	for (var i = 0; i < num_particles; i++) {
		with (particle_data[i]) {
			if (overlay)
				shader_replace_simple_set_hook(38);

			draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

			if (overlay)
				shader_replace_simple_reset_hook();
		}
	}
} else {
	var i = num_particles - 1;

	while (i >= 0) {
		with (particle_data[i]) {
			if (overlay)
				shader_replace_simple_set_hook(38);

			draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

			if (overlay)
				shader_replace_simple_reset_hook();
		}

		i--;
	}
}
