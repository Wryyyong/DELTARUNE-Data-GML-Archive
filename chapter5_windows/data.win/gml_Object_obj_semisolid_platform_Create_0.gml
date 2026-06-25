event_inherited();
overlapping_platform = -4;
widthframes = [[1], [0, 8], [9, 10, 11], [0, 2, 6, 8], [0, 2, 4, 6, 8], [0, 2, 4, 4, 6, 8], [0, 1, 2, 4, 6, 7, 8], [0, 1, 2, 4, 4, 6, 7, 8], [0, 1, 2, 3, 4, 5, 6, 7, 8]];

if (draw_style == 1) {
	sprite_index = spr_vine_platform;
} else if (draw_style == 2) {
	sprite_index = spr_plat_cliffs_platform;
	widthframes = [[1], [0, 2], [0, 1, 2], [0, 1, 1, 2], [0, 1, 1, 1, 2], [0, 1, 1, 1, 1, 2], [0, 1, 1, 1, 1, 1, 2], [0, 1, 1, 1, 1, 1, 1, 2], [0, 1, 1, 1, 1, 1, 1, 1, 2], [0, 1, 1, 1, 1, 1, 1, 1, 1, 2]];
}

num_widthframes = array_length(widthframes);
performs_culling_checks = true;
cull_buffer = 20;
scr_platswap_init(self, 2);
image_speed = 0;
