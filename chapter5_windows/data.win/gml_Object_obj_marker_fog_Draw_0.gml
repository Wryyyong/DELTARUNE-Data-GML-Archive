if (sprite_exists(sprite_index)) {
	gpu_set_fog(true, color, 0, 0);
	draw_self();
	gpu_set_fog(false, c_white, 0, 0);
}
