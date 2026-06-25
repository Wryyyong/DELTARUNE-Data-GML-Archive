if (con == 0) {
	var dist = 999;

	with (obj_mainchara)
		dist = distance_to_object_bbox(other, 1198, true);

	if (dist < 120) {
		con = 1;
		snd_stop(snd_wing);
		snd_play(snd_wing, 0.7, random_range(0.7, 1.1));
		snd_stop(snd_crow);
		snd_play(snd_crow, 0.8, random_range(1, 1.2));
	}
}

if (con == 1) {
	image_index = 0;
	image_speed = 0;
	sprite_index = spr_dw_garden_shearyencounter_wave;
	scr_lerpvar("image_speed", 0.1, 0.3, 15);
	gravity = random_range(-0.25, -1);
	hspeed = random_range(1, 3) * choose(-1, 1);
	con = 2;
}

if (con == 2) {
	depth = 50000;

	if (y < -40)
		instance_destroy();
}
