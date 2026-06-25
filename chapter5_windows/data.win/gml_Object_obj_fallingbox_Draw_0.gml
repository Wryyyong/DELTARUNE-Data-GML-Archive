if (i_ex(obj_heart))
	x_offset = obj_heart.x_offset;

draw_set_alpha(alpha2);
draw_set_colour(merge_colour(#53CBFF, image_blend, fade));
var n = 16;

for (i = 0; i < n; i++) {
	if (i == 0) {
		x1 = (x + _xs) - 2;
		y1 = (y - _ys) + 2;
	} else {
		x1 = x2;
		y1 = y2;
	}

	x2 = x1 + (sin(i + (current_time / ripple_spd)) * max(0, ripple_right));
	y2 = y1 + (_ys / (n / 2));

	if (i == (n - 1)) {
		x2 = (x + _xs) - 2;
		y2 = (y + _ys) - 2;
	}

	d_line_width(x1 + x_offset, y1, x2 + x_offset, y2, 4);
}

for (i = 0; i < n; i++) {
	if (i == 0) {
		x1 = (x - _xs) + 2;
		y1 = (y + _ys) - 2;
	} else {
		x1 = x2;
		y1 = y2;
	}

	x2 = x1 - (sin(i + (current_time / ripple_spd)) * ripple_left);
	y2 = y1 - (_ys / (n / 2));

	if (i == (n - 1)) {
		x2 = (x - _xs) + 2;
		y2 = (y - _ys) + 2;
	}

	d_line_width(x1 + x_offset, y1, x2 + x_offset, y2, 4);
}

if (splash_a == 1) {
	var st = max(44 - (splash_y + _ys), 0);
	var sy = (splash_y - 40) + st;
	var sb = min(98 - (splash_y - 28), 62);
	ossafe_d_sprite_part_ext(spr_boxsplash, splash_ind, 4, st, 57, sb, ((x + _xs) - 2) + x_offset, y + sy, 1, 1, draw_get_colour(), 1);
}

if (splash_a2 == 1) {
	var st = max(44 - (splash_y + _ys), 0);
	var sy = (splash_y - 40) + st;
	var sb = min(98 - (splash_y - 28), 62);
	ossafe_d_sprite_part_ext(spr_boxsplash, splash_ind2, 4, st, 57, sb, (x - _xs) + 4 + x_offset, y + clamp(sy, -_ys, _ys - 16), -1, 1, draw_get_colour(), 1);
}

draw_set_colour(image_blend);
d_line_width((x - _xs) + x_offset, (y - _ys) + 2, x + _xs + x_offset, (y - _ys) + 2, 4);
d_line_width((x - _xs) + x_offset, (y + _ys) - 2, x + _xs + x_offset, (y + _ys) - 2, 4);
draw_set_alpha(1);
