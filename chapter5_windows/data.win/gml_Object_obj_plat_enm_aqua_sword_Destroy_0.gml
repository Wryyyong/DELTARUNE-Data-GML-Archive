if (!initialized)
	exit;

with (protective_bullet)
	instance_destroy();

if (!hit)
	exit;

audio_stop_sound(snd_enemy_defeat_quick);
snd_play(snd_enemy_defeat_quick);
var _col = merge_color(c_gray, other.petal_color, clamp01(other.hp / other.__max_hp));

if (hp > 0) {
	var _dir = irandom(360);
	var _len = 80 + irandom(120);
	snd_play_pitch(snd_creepylaugh, 0.8);
	var _gx = obj_plat_player.x;
	var _gy = obj_plat_player.y - 40;
	var cx = camerax() + (0.5 * camerawidth());

	if (_gx < cx)
		_gx += 180;
	else
		_gx -= 180;

	var _gtime = 18;
	var _respawner = instance_create(_gx, _gy, obj_flower_respwn);

	with (_respawner) {
		colored = true;
		image_blend = _col;
		obj = other.object_index;
		extflag = other.extflag;
		x_home = other.x_home;
		depth = other.depth;
		y_home = other.y_home;
		__spawner = other.__spawner;
		_memory._hp_init = true;
		_memory.__max_hp = other.__max_hp;
		hp = other.hp;
		special_regroup = true;

		regroup_func = function() {
			x = obj_plat_player.x;
			y = obj_plat_player.y - 40;
			var px = x;
			var cx = camerax() + (0.5 * camerawidth());

			if (x < cx)
				x += 180;
			else
				x -= 180;

			var _overlap = collision_circle(x, y, 40, obj_flower_spawnblocker, false, true);

			if (_overlap != -4) {
				scr_debug_print("repositioning!");

				if (abs(cx - px) < 100) {
					x += (-sign(cx - px) * 320);
				} else {
					x -= (sign(x - px) * 100);
					y -= 100;
				}
			}

			with (instance_create(x, y, obj_flower_spawnblocker)) {
				sprite_index = spr_faqua;
				image_xscale = 2;
				image_yscale = 2;
			}
		};

		if (other.wave_manager != -4) {
			wave_manager = other.wave_manager;
			group_id = other.group_id;
			wave_manager.enemies[group_id] = id;
		}

		alarm[0] = _gtime;
		alarm[1] = _gtime / 2;
		alarm[3] = (_gtime / 2) - 1;
	}

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		fadewait = 60;
		colored = true;
		image_blend = _col;
		speed = 10;
		gx = _gx;
		gy = _gy;
		regroup_target = _respawner;
		gtime = _gtime * 0.5;
	}
} else {
	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_hit_vfx;
		image_speed = 1;
	}

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 2;
	}

	with (__spawner)
		instance_destroy();

	spawn_death_coins();

	if (wave_manager != -4) {
		with (wave_manager)
			enemy_defeat(group_id);
	}

	scr_plat_hitstop_global(8);
	var snd = snd_play_pitch(snd_creepylaugh, 0.8);
	snd_pitch_time(snd, 0.4, 15);
	snd_volume(snd, 0, 30);

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		speed = 12;
		colored = true;
		amount = 12;
		image_blend = _col;
	}
}
