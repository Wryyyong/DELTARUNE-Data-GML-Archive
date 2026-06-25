event_inherited();

if (alarm[0] < 20) {
	image_alpha *= 0.9;
	active = false;
}

speed = ((speed - min_speed) * 0.96) + min_speed;
gravity = (speed / min_speed / 24) - (1/30);
spinspeed = scr_approach_curve(spinspeed, 0, alarm[0] / 2, 0);
