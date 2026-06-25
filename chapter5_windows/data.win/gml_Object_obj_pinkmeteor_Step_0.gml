event_inherited();
var _freeze = false;

if (!_freeze) {
	life_time++;

	switch (phase) {
		case 0:
			phase++;
			life_time = 0;
			break;

		case 1:
			var _pre_boom_frames = 15;
			var _speedoflight = (((_pre_boom_frames + 2) - life_time) / (_pre_boom_frames + 2)) * 2.5;
			var i = 0;

			repeat (5) {
				lightray_dir[i] += (3 + i) * (1 - (2 * (i % 2))) * _speedoflight * 2;
				lightray_dist[i] += (7 + i) * _speedoflight * 2;
				i++;
			}

			if (life_time > _pre_boom_frames) {
				phase++;
				life_time = 0;
				snd_play(snd_explosion);
				scr_shakescreen();

				with (obj_shake) {
					shakex = 30;
					shakey = 30;
					shakesign = 0.5;
				}

				heat_alpha += 0.1;
				var _dir = 55;
				var _spd = 7 + random(15);

				repeat (16) {
					var _boombit = instance_create_depth(x, y - 48, depth + 3, obj_explosion_flamingbit);
					_boombit.direction = (_dir - 1) + random(2);
					_boombit.speed = _spd;
					_dir += 4.666666666666667;
					_spd += (5 + random(5));

					if (_spd > 22)
						_spd -= 15;
				}

				mother = -4;
				global.turntimer = min(global.turntimer, 1);
			}

			break;

		case 2:
			x = max(camera_get_view_x(view_camera[0]) + 16, x);

			if (life_time <= 10) {
				var _boom = instance_create_depth(x + lengthdir_x(life_time * 12, pattern_dir), (y - 80) + lengthdir_y(life_time * 9, pattern_dir), depth + 2, obj_slidedust);
				pattern_dir = scr_wrap(pattern_dir + 60 + random(90), 0, 360);
				_boom.image_xscale = 2;
				_boom.image_yscale = _boom.image_xscale;
				_boom.x -= 25 * _boom.image_xscale;
				_boom.y -= 33 * _boom.image_yscale;
				_boom.sprite_index = spr_explosion_round;
				_boom.image_speed = 0.5;
				_boom.alarm[5] = _boom.image_number * (1 / _boom.image_speed);
			}

			if (life_time == 11) {
				with (obj_slidedust) {
					if (sprite_index == spr_explosion_round) {
						image_speed = 0.334;
						alarm[5] = floor(alarm[5] * 1.5);
					}
				}
			}

			heat_alpha -= 0.005;

			if (heat_alpha <= 0)
				instance_destroy();

			break;
	}
} else {
	x -= hspeed;
	y -= vspeed;

	if (radius > 128)
		radius = 128;
	else
		radius = max(48, (48 + ((radius - 48) / 2)) - 1);
}
