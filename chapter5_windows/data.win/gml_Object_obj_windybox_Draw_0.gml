if (!i_ex(obj_growtangle))
	exit;

scr_draw_in_box_begin();
d_rectangle_color(obj_growtangle.x - 75, obj_growtangle.y - 75, obj_growtangle.x + 75, obj_growtangle.y + 75, 0, 0, 0, 0, false);

for (xnum = 0; xnum < 4; xnum++) {
	for (ynum = 0; ynum < 4; ynum++) {
		var tempx = xspeed[xnum][ynum] * max(scaler, 0);
		var tempy = -xspeed[xnum][ynum] / 2;
		var dir = point_direction(0, 0, tempx, tempy);
		draw_sprite_ext(spr_leafling_petal, 0, xstar[xnum][ynum], ystar[xnum][ynum], 2, 1, dir, c_dkgray, 1);
		xstar[xnum][ynum] += tempx;
		ystar[xnum][ynum] += tempy;

		if (ystar[xnum][ynum] > (y + 200)) {
			xstar[xnum][ynum] = x + (xnum * 50) + 25 + random(25);
			ystar[xnum][ynum] -= 200;
			xspeed[xnum][ynum] = -5 - random(3.5);
		}

		if (xstar[xnum][ynum] < x) {
			ystar[xnum][ynum] = y + (ynum * 50) + 25 + random(25);
			xstar[xnum][ynum] += 200;
			xspeed[xnum][ynum] = -5 - random(3.5);
		}
	}
}

scr_draw_in_box_end();
