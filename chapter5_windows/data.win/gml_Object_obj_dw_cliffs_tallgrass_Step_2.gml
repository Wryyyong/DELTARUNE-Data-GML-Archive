image_index = lerp(image_index, sign(touching) * sprite_get_number(sprite_index), 0.25);

if (touching && wastouching == false) {
	var dist;

	if (instance_exists(obj_mainchara))
		dist = point_distance(x + 19.5, y + 5.5, obj_mainchara.x, obj_mainchara.y);

	if (instance_exists(obj_mainchara_dash)) {
		dist = point_distance(x + 19.5, y + 5.5, obj_mainchara_dash.x, obj_mainchara_dash.y);
		cut_down();
	}

	if (dist < 480 && touching != 2) {
		var vol = scr_progress(dist, 720, 0, 0, 0.5);
		snd_stop(snd_wing);
		snd_play(snd_wing, vol, 0.9);
	}
}

wastouching = touching;

if (global.interact != 0)
	exit;

touching = false;
