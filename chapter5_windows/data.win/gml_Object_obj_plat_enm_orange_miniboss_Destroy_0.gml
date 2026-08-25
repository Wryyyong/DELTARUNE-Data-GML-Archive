with (__spawner)
	instance_destroy();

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

if (hp > 0) {
	var _dir = irandom(360);
	var _len = 80 + irandom(120);
	snd_play_pitch(snd_creepylaugh, 0.8);
	var _gx = 0;
	var _gy = 0;
	var _gtime = 20 + (max(0, hp - 3) * 10);

	with (instance_create(_gx, _gy, obj_flower_respwn)) {
		obj = other.object_index;
		extflag = other.extflag;
		x_home = other.x_home;
		y_home = other.y_home;
		hp = other.hp;
		alarm[0] = _gtime;
		alarm[1] = _gtime / 2;
	}
} else {
	scr_plat_hitstop_global(8);
	var snd = snd_play_pitch(snd_creepylaugh, 0.8);
	snd_pitch_time(snd, 0.4, 15);
	snd_volume(snd, 0, 30);

	with (obj_plat_bullet) {
		scr_doom(self, 30);
		scr_lerpvar("image_alpha", image_alpha, 0, 30);
	}

	scr_flower_die(4, 12, 12, coindrops);

	with (obj_plat_enm_greenfood_base) {
		hit = 1;
		instance_destroy();
	}
}
