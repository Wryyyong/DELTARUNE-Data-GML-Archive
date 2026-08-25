if (!init) {
	init = true;

	if (colored)
		particle_system.shader = 3;

	var i = 0 - (spread / amount / 2);

	if (wall_smash)
		i += (direction - (spread / 2));
	else
		i += image_angle;

	particle_system.auto_cleanup = true;

	repeat (amount) {
		i += (spread / amount);
		var dir = i + random_range(-20, 20);
		var spd = speed + random(5);

		if (flower_pattern) {
			var _segment = 360 / flower_sides;
			var _raw_dir = dir;
			dir = (cos((dir / _segment) * pi) * (_segment / 2)) + (floor(dir / _segment) * _segment);
			spd = (speed + random(2) + abs(sin((_raw_dir / 360) * pi * flower_sides) * 2)) - 2;
		}

		var data = {
			sprite_index: sprite_index,
			image_blend: image_blend,
			hspeed: lengthdir_x(spd, dir),
			vspeed: lengthdir_y(spd, dir),
			image_xscale: scale,
			image_yscale: scale,
			custom_data: {
				f: choose(0.4, 0.5, 0.6, 0.7, 0.8),
				rspeed: 1 + irandom(5),
				gx: x,
				gy: y,
				gtime: gtime,
				gtime_now: 0,
				redirecting: false,
				startx: 0,
				starty: 0,
				fadewait: 10 + irandom(10)
			},
			image_angle: irandom(360)
		};
		on_spawn(data);
		particle_system.emit(data, true);
	}

	if (regroup_target == -4)
		instance_destroy();
	else
		alarm[0] = gtime;
}

if (global.pause_plat)
	scr_pause_alarms();
