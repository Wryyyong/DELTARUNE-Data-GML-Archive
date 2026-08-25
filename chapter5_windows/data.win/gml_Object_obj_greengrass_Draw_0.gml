for (var i = 0; i < image_xscale; i += 1) {
	for (var j = 0; j < image_yscale; j += 1) {
		var xloc = x + (40 * i);
		var yloc = y + (40 * j);
		var ind = index + (((xloc + yloc) / 80) % 9);
		draw_sprite_ext(sprite_index, ind, xloc, yloc, 1, 1, image_angle, image_blend, image_alpha);
	}
}
