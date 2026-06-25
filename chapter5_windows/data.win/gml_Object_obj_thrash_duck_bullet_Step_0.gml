event_inherited();

if (gravity == 0 && x < (obj_growtangle.x - (obj_growtangle.sprite_width / 2))) {
	gravity = 0.5;
	spin = 7;
}

image_angle += spin;

if (youve_quacked_your_last) {
	if (speed < 0) {
		if (!its_over) {
			if (abs(x - (obj_heart.x + 10)) <= 32) {
				snd_play(snd_grab);
				its_over = true;
				depth = obj_heart.depth + 1;
				obj_heart.wspeed = 0;
				speed = 0;
				scr_lerpvar("arm_index", 0, 2, 4);
				alarm[0] = 2;
				alarm[1] = 20;
			}
		}
	}
}

if (its_over)
	exit;

if (youve_quacked_your_last) {
	if (!play_you_out) {
		if (speed <= 0) {
			global.batmusic[0] = snd_init("thrashmachine.ogg");
			global.batmusic[1] = mus_loop_ext(global.batmusic[0], 1, 1);
			play_you_out = true;
		}
	}

	y = obj_heart.y + 10;
	speed = scr_approach(speed, -0.5, 0.5);
	var _var = sin(global.time * 0.25) * 16;
	image_angle = min(-speed * 4, 0);
	image_blend = make_color_rgb(239 + _var, 239 + _var, 239 + _var);
}
