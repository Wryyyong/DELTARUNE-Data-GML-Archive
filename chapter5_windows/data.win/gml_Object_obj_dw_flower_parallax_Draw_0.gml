var base_x = camerax() / 2;

for (var k = 0; k < 2; k++) {
	var base_x_offset = base_x + (k * 860);

	for (var i = 0; i < array_length_1d(flower_bg); i++) {
		for (var j = 0; j < array_length_1d(flower_bg[i]); j++) {
			var x_offset = ((i % 2) == 0) ? 0 : 80;
			draw_sprite_ext(flower_bg[i][j], 0, 20 + base_x_offset + (j * 140) + x_offset, cameray() + 8 + (i * 80), 2, 2, 0, c_white, flower_alpha);
		}
	}
}
