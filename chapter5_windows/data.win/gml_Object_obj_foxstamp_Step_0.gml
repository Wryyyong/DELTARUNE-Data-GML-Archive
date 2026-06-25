if (!init) {
	init = true;

	if (change)
		timer = floor(-change);

	scr_lerpvar("vspeed", 4, 0, 5, 1, "out");
}

glow_alpha -= 0.05;
timer++;

if (timer > 0) {
	stamp_alpha = lerp(stamp_alpha, 0, 0.1);
	image_alpha = stamp_alpha;

	if (stamp_alpha <= 0)
		instance_destroy();
}

if (change && timer == ceil(-change * 0.5)) {
	if (paw_frame == 0)
		scr_lerpvar("paw_frame", paw_frame, 4, 15);
	else if (paw_frame == 2)
		scr_lerpvar("paw_frame", paw_frame, 6, 15);
	else if (paw_frame == 4)
		scr_lerpvar("paw_frame", paw_frame, 0, 15);
	else if (paw_frame == 6)
		scr_lerpvar("paw_frame", paw_frame, 2, 15);
}

if (stamp_alpha > 0.7) {
	var _angle = random(360);
	var _xx = x + ((sprite_width / 2) * cos(((2 * pi) * _angle) / 360));
	var _yy = y + ((sprite_height / 2) * sin(((2 * pi) * _angle) / 360));
}
