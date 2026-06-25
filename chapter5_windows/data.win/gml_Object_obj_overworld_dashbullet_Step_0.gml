if (init == 0) {
	y = ystart + 30;
	init = 1;

	with (instance_create(x, y, obj_animation)) {
		sprite_index = spr_splash;
		image_speed = 0.2;
	}

	scr_lerpvar("y", y, ystart, 15, 3, "out");
	snd_stop(snd_grab);
	snd_play(snd_grab);
	hspeed_start = hspeed;
	vspeed_start = vspeed;
}

if (x < (camerax() - 40)) {
	instance_destroy();
	exit;
}

var stopped = 0;

with (obj_mainchara_dash)
	stopped = hitstop > 0;

if (stopped) {
	hspeed = 0;
	vspeed = 0;
	exit;
}

timer++;
var cx = camerax();
var cw = camerawidth() * 0.5;

if (con == 0) {
	image_angle = direction;
	x = lerp(x, cx + cw + lengthdir_x(cw, 180 + direction), 0.8);

	if (timer >= timermax) {
		hspeed = lengthdir_x(4, direction);
		con = 1;
		scr_doom(self, 80);
		snd_stop(snd_swing);
		snd_play(snd_swing);
	}
} else if (con == 1) {
	scr_afterimage().image_alpha = 0.5;
} else if (con == 2) {
	if (targeting_delay > 0) {
		targeting_lerp++;
		hspeed = lerp(hspeed_start, target_hspeed, clamp01((targeting_lerp - (targeting_delay * 0.5)) / 30));
		vspeed = lerp(vspeed_start, target_vspeed, clamp01(targeting_lerp / targeting_delay));
	}
}
