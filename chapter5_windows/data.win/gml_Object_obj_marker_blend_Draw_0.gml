if (sprite_exists(sprite_index)) {
	var rem = gpu_get_blendmode();
	gpu_set_blendmode(blendmode);
	draw_self();
	gpu_set_blendmode(rem);
}
