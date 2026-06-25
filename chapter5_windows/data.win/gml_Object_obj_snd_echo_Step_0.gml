if (!init) {
	init = true;
	timer = delay;
}

if (timer >= delay) {
	snd_play_x(sound, vol, pitch);
	timer = 0;
	vol -= decay;

	if (pitch_shift)
		pitch += pitch_shift;

	if (vol <= 0)
		instance_destroy();
} else {
	timer++;
}
