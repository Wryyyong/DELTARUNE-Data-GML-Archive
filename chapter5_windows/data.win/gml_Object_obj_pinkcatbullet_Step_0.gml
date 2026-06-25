enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

if (wall_destroy == 1) {
	if (x < (__view_get(e__VW.XView, 0) - 80) && hspeed <= 0)
		instance_destroy();

	if (x > (__view_get(e__VW.XView, 0) + 760) && hspeed >= 0)
		instance_destroy();

	if (y < (__view_get(e__VW.YView, 0) - 80))
		instance_destroy();

	if (y > (__view_get(e__VW.YView, 0) + 580))
		instance_destroy();
}

life_time++;

if (spin_radius > 0) {
	spin_dir -= 45;

	if (spin_dir < 0)
		spin_dir += 360;

	x += lengthdir_x(spin_radius, spin_dir);
	y += lengthdir_y(spin_radius, spin_dir);
}

switch (mode) {
	case 1:
		float_dir += 5;

		if (float_dir >= 360)
			float_dir -= 360;

		x += lengthdir_x(0.75, float_dir);

		if (x > scr_get_box(2) && x < scr_get_box(0)) {
			if (x < scr_get_box(4))
				x -= 1;
			else
				x += 1;
		}

		break;

	case 2:
		float_dir += 10;

		if (float_dir >= 360)
			float_dir -= 360;

		x += lengthdir_x(0.25, float_dir);
		break;
}
