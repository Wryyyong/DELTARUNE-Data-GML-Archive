with (bouncestring)
	fall_offscreen();

if (!hit)
	exit;

audio_stop_sound(snd_enemy_defeat_quick);
snd_play(snd_enemy_defeat_quick);

with (obj_plat_bulletred_ring)
	instance_destroy();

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

scr_plat_hitstop_global(8);
var snd = snd_play_pitch(snd_creepylaugh, 0.8);
snd_pitch_time(snd, 0.4, 15);
snd_volume(snd, 0, 30);
scr_flower_die(3, undefined, undefined, coindrops);
