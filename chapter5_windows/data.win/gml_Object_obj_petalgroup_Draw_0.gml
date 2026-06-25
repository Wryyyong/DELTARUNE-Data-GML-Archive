draw_self();

for (var i = 0; i < group_size; i++)
	draw_sprite_ext(sprite_index, image_index, group[i][0], group[i][1], image_xscale, image_yscale, 0, c_white, image_alpha);
