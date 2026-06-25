event_inherited();

if (friction > 0) {
	var _minspeed = 2/3;
	friction = clamp((speed - _minspeed) / 4, 0, friction);

	if (friction <= 0)
		speed = _minspeed;
}

if (gravity > 0) {
	if (speed >= 12)
		gravity = min(gravity, 1);
}

life_time += 1;
var _limit = max(80, 720 / max(speed, 0.1));

if (life_time == 1) {
	var _highest_id = -1;
	var _amount = 0;

	with (obj_pinklanebullet) {
		if (life_time == 1 || life_time == 0) {
			_amount++;

			if (id > _highest_id)
				_highest_id = id;
		}
	}

	if (id == _highest_id) {
		if (_amount < 2) {
			snd_play(snd_heartshot_dr, 1, 0.65);
		} else {
			snd_play(snd_heartshot_dr, 1, 0.4);
			snd_play(snd_heartshot_dr, 1, 0.9);
		}
	}
}

if (life_time < _limit) {
	image_alpha = clamp(image_alpha + 0.25, 0, 1);
} else if (life_time >= _limit) {
	image_alpha -= 0.1;

	if (image_alpha <= 0.001)
		instance_destroy();
}
