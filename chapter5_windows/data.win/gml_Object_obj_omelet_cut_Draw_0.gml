draw_self();

if (timer == 1) {
	d3d_set_fog(true, c_white, 0, 1);
	draw_self();
	d3d_set_fog(false, c_black, 0, 0);
}
