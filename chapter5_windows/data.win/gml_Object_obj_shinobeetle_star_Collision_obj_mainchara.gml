if (active) {
	hitplayer = true;
	active = false;
	speed = 0;

	with (other)
		freeze = 1;

	snd_play(snd_b);
	scr_doom(id, 8);
}
