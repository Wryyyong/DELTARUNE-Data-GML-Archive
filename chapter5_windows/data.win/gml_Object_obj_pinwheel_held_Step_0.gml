var winddir = scr_wind_direction();

if (upright)
	pinwheel_angle += ((winddir - 1) * 12);

if (held) {
	if (!upright) {
		upright = true;
		image_angle = 0;
	}
}
