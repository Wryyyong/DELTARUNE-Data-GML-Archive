if (clipping) {
	gpu_set_blendenable(false);
	gpu_set_colorwriteenable(false, false, false, true);
	draw_set_alpha(0);
	draw_rectangle(x - sprite_width, y - sprite_height, x + sprite_width + sprite_width, y + sprite_height + sprite_height, false);
	draw_set_alpha(1);
	draw_self();
	gpu_set_blendenable(true);
	gpu_set_colorwriteenable(true, true, true, true);
	gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);
	gpu_set_alphatestenable(true);
}

draw_sprite_ext(sprite_index, image_index, x + x_off, y + y_off, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
gpu_set_alphatestenable(false);
gpu_set_blendmode(bm_normal);
