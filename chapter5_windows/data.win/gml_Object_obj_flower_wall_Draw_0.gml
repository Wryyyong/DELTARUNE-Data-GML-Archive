if (i_ex(obj_heart))
	x_offset = obj_heart.x_offset;

draw_sprite_ext(sprite_index, 0, x + x_offset, y, xs, ys, image_angle, c_white, 1);
draw_sprite_ext(sprite_index, 1, x + x_offset, y, xs, ys, image_angle, c_black, 1);
image_angle += (spd * side);
timer += 1;

if ((x + x_offset) > camerax()) {
}

wait -= 1;

if (act == 0) {
	xs += ((xs2 - xs) * 0.25);
	xs2 += ((2 - xs2) * 0.25);

	if (timer > 10) {
		ys += ((ys2 - ys) * 0.25);
		ys2 += ((2 - ys2) * 0.25);
	}

	if (point_distance(x, y, xstart, ystart) > 20 && wait > 0)
		act = 1;
}

if (act == 1) {
	xs = scr_approach(xs, 0, 0.1);
	ys = scr_approach(xs, 0, 0.1);
}
