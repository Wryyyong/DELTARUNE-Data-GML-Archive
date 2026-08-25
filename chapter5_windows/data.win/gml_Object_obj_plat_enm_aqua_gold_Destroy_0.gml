if (!initialized)
	exit;

if (!hit)
	exit;

audio_stop_sound(snd_enemy_defeat_quick);
snd_play(snd_enemy_defeat_quick);

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_hit_vfx;
	image_speed = 1;
}

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_smokepuff;
	image_speed = 2;
}

var _col = merge_color(c_gray, other.petal_color, clamp01(other.hp / other.__max_hp));

if (hp > 0) {
	global.flag[1896] = 1;
	var _dir = irandom(360);
	var _len = 80 + irandom(120);
	snd_play_pitch(snd_coin, min(1.8, 1.1 - (0.05 * (hp - 999))));
	var _gx = x;
	var _gy = y;
	var len = random_range(150, 180);
	var dir = random_range(0, 360);

	while (point_distance(x, y, _gx, _gy) < 100) {
		_gx = random_range(240, 620);
		_gy = random_range(100, 300);
	}

	var _gtime = max(3, 20 + (hp - 999));

	with (instance_create(_gx, _gy, obj_flower_respwn)) {
		obj = other.object_index;
		extflag = other.extflag;
		x_home = other.x_home;
		colored = true;
		image_blend = _col;
		depth = other.depth;
		_memory._hp_init = true;
		_memory.__max_hp = other.__max_hp;
		y_home = other.y_home;
		__spawner = other.__spawner;
		hp = other.hp;
		alarm[0] = _gtime;
		alarm[1] = _gtime / 2;
	}

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		fadewait = 60;
		colored = true;
		image_blend = _col;
		speed = 10;
		gx = _gx;
		gy = _gy;
		regroup_target = id;
		gtime = _gtime * 0.5;
	}
}
