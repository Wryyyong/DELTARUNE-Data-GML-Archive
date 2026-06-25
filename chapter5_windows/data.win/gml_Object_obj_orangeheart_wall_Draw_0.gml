if (x > (camerax() + camerawidth() + 32))
	exit;

if (breakable || bounceable) {
	image_blend = merge_color(c_aqua, c_blue, 0.5);
	var _color = image_blend;
}

if (draw_prev)
	draw_sprite_ext(sprite_index, image_index, xprevious, yprevious, image_xscale, image_yscale, image_angle, c_gray, image_alpha);

if (cactus) {
	draw_sprite_part_ext(spr_flowery_cactus, 0, 0, 0, 24, image_yscale - 13, x - 4, y, 1, 1, image_blend, image_alpha);
} else if (bamboo) {
	var _color;

	if (!breakable) {
		_color = 16777215;

		with (obj_orangeheart) {
			if (height_val != -3.141592653589793) {
				var _sin = 1 - (sin(height_val) * 0.66);
				_color = make_color_rgb(255 * _sin, 255 * _sin, 255 * _sin);
			}
		}
	}

	for (var a = 0; a < array_length(leaves); a++)
		draw_sprite_ext(spr_bamboo_leaves, 0, x + 8, y + leaves[a][0], leaves[a][1], 1, 0, _color, image_alpha);

	draw_sprite_part_ext(spr_bamboo_wall, 0, 0, bamboo_counter, 16, image_yscale, x, y, 1, 1, _color, image_alpha);
} else {
	draw_self();
}

if (vase)
	draw_sprite_ext(spr_flowery_vase, cactus, x + (image_xscale * 0.5), y + image_yscale, 1, 1, 0, image_blend, image_alpha);
