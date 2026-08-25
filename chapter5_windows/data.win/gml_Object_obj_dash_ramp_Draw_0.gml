for (var i = 0; i <= multiples; i++) {
	var _x = x;
	var _y = y_back + ((i / multiples) * abs(y - y_back));
	draw_sprite_ext(sprite_index, image_index, _x, _y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
