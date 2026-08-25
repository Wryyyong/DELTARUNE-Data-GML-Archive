for (var i = 0; i < array_length(smokepuff); i++) {
	with (smokepuff[i]) {
		var col = merge_color(c_black, c_gray, 1 - (size / 20));
		draw_sprite_ext(spr_circle_256_aa, 0, x, y, size / 256, size / 256, 0, col, alpha);
	}
}
