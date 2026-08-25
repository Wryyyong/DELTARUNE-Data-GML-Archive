if (collision_rectangle(x - 20, y, x + 20, y + 60, obj_mainchara_dash, false, true)) {
	if (!obj_mainchara_dash.impacted) {
		if (obj_mainchara_dash.hspeed < 0)
			other.pinwheel_rotation_speed = min(obj_mainchara_dash.hspeed, other.pinwheel_rotation_speed);
		else
			other.pinwheel_rotation_speed = max(obj_mainchara_dash.hspeed, other.pinwheel_rotation_speed);
	}
}

pinwheel_angle += pinwheel_rotation_speed;
pinwheel_rotation_speed = scr_approach(pinwheel_rotation_speed, 0, pinwheel_rotation_falloff);
