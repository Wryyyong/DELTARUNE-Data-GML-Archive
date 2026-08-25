with (other) {
	if (hp > 0) {
		hp -= 1;
		flash = 1;
		snd_play_x(snd_power, 0.7, 1.3);
	} else {
		snd_play(snd_bump);
	}
}

instance_destroy();
