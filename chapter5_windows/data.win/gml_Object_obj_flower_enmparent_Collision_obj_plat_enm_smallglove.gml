if (other.con != 2)
	exit;

if (parallax_depth != 0)
	exit;

if (hit <= 0) {
	with (other)
		instance_destroy();

	hit = 3;
	hp = 0;
	scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
	hit_other = other;
	audio_stop_sound(snd_punchweak);
	snd_play(snd_punchweak);
	event_user(11);
}
