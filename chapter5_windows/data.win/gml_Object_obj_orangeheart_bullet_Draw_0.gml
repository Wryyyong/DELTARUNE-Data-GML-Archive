var _x = mean(x, xprevious);
var _y = mean(y, yprevious);
var _color;

if (image_blend == c_white) {
	_color = 16777215;

	with (obj_orangeheart) {
		if (height_val != -3.141592653589793) {
			var _sin = 1 - (sin(height_val) * 0.66);
			_color = make_color_rgb(255 * _sin, 255 * _sin, 255 * _sin);
		}
	}
} else {
	_color = image_blend;
}

if (drawprevious)
	draw_sprite_ext(sprite_index, image_index, _x, _y, image_xscale, image_yscale, image_angle, c_gray, image_alpha);

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, _color, image_alpha);
