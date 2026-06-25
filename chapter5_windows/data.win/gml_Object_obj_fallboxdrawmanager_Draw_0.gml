if (i_ex(obj_heart))
	x_offset = obj_heart.x_offset;

for (i = 2; i > -1; i--) {
	ii = 0;

	while (ii < 40)
		ii++;

	cloudx[i] -= 2 + (4 * (2 - i));

	if (cloudx[i] < -640)
		cloudx[i] += 640;
}

if (i_ex(obj_heart))
	cloudy = scr_approach(cloudy, -80, 12);
else
	cloudy = scr_approach(cloudy, 480, 12);

with (obj_fallingbox) {
	if (i_ex(obj_heart))
		x_offset = obj_heart.x_offset;

	draw_set_colour(image_blend);
	draw_set_colour(merge_colour(#53CBFF, image_blend, fade));
	draw_set_alpha(alpha * alpha2);
	draw_set_alpha(1);
}

with (obj_pathbox) {
	draw_set_colour(image_blend);
	draw_set_alpha(alpha * alpha2);
	var n = 80;

	if (i_ex(obj_heart) && obj_heart.dash_stop <= 0)
		add -= 10;

	for (i = 0; i < (n + 5); i++) {
		var xx = (x - _xs) + ((i * (_xs * 2)) / n) + add;

		if (add <= -(floor(_xs * 2) / n))
			add = 0;

		draw_set_colour(c_gray);

		if (xx > (x - _xs) && xx < (x + _xs))
			d_line(xx + x_offset, y - _ys, xx + x_offset, y + _ys);
	}

	draw_set_alpha(1);
}
