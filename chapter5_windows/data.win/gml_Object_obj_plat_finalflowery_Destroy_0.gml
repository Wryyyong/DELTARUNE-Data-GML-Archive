if (!hit)
	exit;

if (snd_is_playing(dronesnd))
	snd_stop(dronesnd);

audio_stop_sound(snd_punchweak);
snd_play(snd_punchweak);

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_hit_vfx;
	image_speed = 1;
}

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_smokepuff;
	image_speed = 2;
}

with (obj_plat_loopboundary)
	instance_destroy();

with (__spawner)
	instance_destroy();

scr_plat_hitstop_global(8);
var snd = snd_play_pitch(snd_creepylaugh, 0.8);
snd_pitch_time(snd, 0.4, 15);
snd_volume(snd, 0, 30);

with (obj_plat_bullet) {
	scr_doom(self, 30);
	scr_lerpvar("image_alpha", image_alpha, 0, 30);
}
