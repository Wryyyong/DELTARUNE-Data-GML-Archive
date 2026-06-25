if (color == #020000) {
	if (cam_spd == 1) {
		x_offset = (camerawidth() / cam_x) - x;
	} else {
		x_offset += (((camerawidth() / cam_x) - x - x_offset) * cam_spd);
		cam_spd = scr_approach(cam_spd, 1, 0.05);
	}

	freeze_wait -= 1;
}
