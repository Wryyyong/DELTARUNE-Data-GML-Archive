for (var i = 0; i < array_length(blocks); i++) {
	var blok = blocks[i];

	if (!blok.skip) {
		var _scale = 0.1171875 * blok.scale;
		draw_sprite_ext(spr_circle_256_aa, 0, blok.x + 20, blok.y + 20, _scale, _scale, 0, #84F9FF, 1);
	}
}
