if (!jumping && !impacted) {
	jumping = 1;
	snd_play(snd_jump);
	jumpspd = jumpspdinit;
}
