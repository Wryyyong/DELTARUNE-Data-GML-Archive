image_speed = 0.25;

with (obj_attack_blue_revolver_bullet) {
	image_blend = c_white;
	speed = -2 - (1 * my_counter);
	active = true;
	scr_script_delayed(scr_lerpvar, 4, "speed", speed, 16, 48);
	hardcoded_pushback = true;

	with (scr_afterimage_grow()) {
		image_blend = c_yellow;
		depth++;
		target = other.id;
	}
}
