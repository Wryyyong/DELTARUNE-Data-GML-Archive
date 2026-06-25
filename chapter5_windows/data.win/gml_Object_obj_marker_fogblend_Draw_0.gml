if (sprite_exists(sprite_index)) {
	var rem = gpu_get_blendmode();
	gpu_set_blendmode(blendmode);
	gpu_set_fog(true, color, 0, 0);
	draw_self();
	gpu_set_fog(false, c_white, 0, 0);
	gpu_set_blendmode(rem);
}
