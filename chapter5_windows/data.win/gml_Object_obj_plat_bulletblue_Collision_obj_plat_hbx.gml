if (neutralized > 0)
	exit;

audio_stop_sound(snd_punchweak);
snd_play(snd_punchweak);

if (instance_exists(other.owner) && instance_exists(obj_plat_player)) {
	if (other.owner.id == obj_plat_player.id) {
		with (other.owner) {
			do_hitstop(other.hitstop_value);
			scr_plat_hitstop_global(other.hitstop_value);
			parry = max(parry, 4);
		}
	}
}

with (scr_plat_vfx(5555)) {
	die_animend = 1;
	depth -= 1;
}

if (neutralizable) {
	event_user(10);
} else {
	instance_destroy();

	if (coindrops > 0)
		scr_plat_makecoins(x, y, -coindrops, 90, 90, 8, 4, depth);
}
