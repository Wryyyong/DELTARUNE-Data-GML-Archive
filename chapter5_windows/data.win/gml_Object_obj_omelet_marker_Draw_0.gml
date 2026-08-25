draw_self();
timer++;

if (timer == 2)
	x -= 5;

if (timer == 3) {
	x += 8;
	flash = 0;
}

if (timer == 4)
	x -= 4;

if (timer == 5)
	x += 1;

if (timer == 6 && i_ex(obj_orange_enemy)) {
	image_angle = -15;
	scr_lerpvar("x", x, camerax() + 420, 10, 2, "out");
	scr_lerpvar("y", y, (cameray() + 250) - (obj_orange_enemy.punchomeletcount * 12), 10, 2, "out");
}

if (flash == 1) {
	d3d_set_fog(true, c_white, 0, 1);
	draw_self();
	d3d_set_fog(false, c_black, 0, 0);
}
