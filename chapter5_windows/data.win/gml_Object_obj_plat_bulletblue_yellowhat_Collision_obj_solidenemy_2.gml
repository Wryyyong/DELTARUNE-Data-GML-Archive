if (hspeed > 0 && !slowing_down) {
	slowing_down = true;
	accel = -0.5 * abs(accel);
}
