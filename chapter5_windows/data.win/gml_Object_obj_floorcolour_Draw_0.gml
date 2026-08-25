if (a > 0) {
	var cx = camerax();
	var cy = cameray();

	if (!surface_exists(surf))
		surf = surface_create(w, h);

	surface_set_target(surf);
	draw_clear_alpha(c_black, 0);
	draw_surface_part(application_surface, x - cx, y - cy, w, h, 0, 0);
	gpu_set_blendmode_ext(bm_dest_color, bm_zero);
	draw_sprite_ext(sprite_index, image_index, 0, 0, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	draw_surface_ext(surf, x, y, 1, 1, 0, c_white, a);
	gpu_set_blendmode(bm_add);
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, a * 0.3);
	gpu_set_blendmode(bm_normal);
}
