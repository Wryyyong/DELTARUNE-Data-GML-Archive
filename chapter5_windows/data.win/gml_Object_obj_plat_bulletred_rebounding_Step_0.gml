if (con == -1) {
	image_alpha = scr_approach(image_alpha, 0, 0.15);

	if (image_alpha <= 0) {
		instance_destroy();
		exit;
	}
}

if (global.pause_plat)
	exit;

image_alpha = min(image_alpha, 1);

if (!init) {
	init = true;

	if (!depthinit)
		scr_plat_depthcast();
}

timer++;

if (make_sounds && (timer % 2) == 0 && instance_exists(obj_plat_player)) {
	var is_right = x > obj_plat_player.x;
	snd_play(snd_wing, clamp01(1 - (abs(x - obj_plat_player.x) / 200)), 1.7 + (is_right * 0.6));
}

speed = scr_approach(speed, 8, 0.2);

if (!stopped) {
	image_angle -= spinspeed;
	image_index = 2;
} else {
	spinspeed *= 0.9;
	image_angle -= spinspeed;
	speed = 0;
	image_index = 0;

	if (abs(spinspeed) < 0.2)
		image_alpha -= 0.1;
}

if (place_meeting(x, y, obj_plat_floor)) {
	stored_speed = speed;
	event_user(9);
}
