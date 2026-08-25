if (overlay)
	shader_replace_simple_set_hook(38);

if (count <= 1) {
	draw_self_ext(sprite_index, image_index, x, y, image_yscale, image_xscale, image_angle, image_blend, image_alpha);
} else {
	for (var i = 0; i < count; i++)
		draw_self_ext(sprite[i], image_index + ioff[i], x + (subx[i] * image_xscale), y + (suby[i] * image_yscale), flip[i] * image_xscale);
}

if (i_ex(obj_towery_orbiter) && obj_towery_orbiter.debug_view == true)
	draw_rectangle(x - (40 * image_xscale), y - (40 * image_yscale), x + (40 * image_xscale), y + (40 * image_yscale), true);

if (overlay)
	shader_replace_simple_reset_hook();
