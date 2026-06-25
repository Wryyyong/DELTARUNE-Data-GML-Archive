if (global.pause_plat || !i_ex(obj_plat_player))
	exit;

if (floortex == -4) {
	floortex = collision_line(x + 2, y, bbox_right - 2, y, obj_plat_floortex_FLOOR, 0, 1);

	if (instance_exists(floortex)) {
		floortex_x = floortex.x - x;
		floortex_y = floortex.y - y;
	}
}

timer++;

if (timer == timermax) {
	switch (state) {
		case 0:
			scr_lerpvar("x", x, xstart - 80, 20, 0, "inout");
			timer = timermax;
			state++;
			break;

		case 1:
			scr_lerpvar("x", x, xstart, 20, 0, "inout");
			timer = timermax;
			state--;
			break;
	}
}

if (state == 10)
	x = xstart + position_offset + (amp * sin(degtorad((timer + timer_start) * freq)));

if (state == 11)
	y = ystart + position_offset + (amp * sin(degtorad((timer + timer_start) * freq)));

scr_plat_set_difference();

if (instance_exists(floortex))
	scr_floortex_shift_objects(floortex, dif_x, dif_y);
