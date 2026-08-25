if (done)
	exit;

if (!init) {
	init = true;

	if (delay > 0) {
		inverse = true;
		time = maxsize;
	} else {
		time = 12 - maxsize;
	}
}

if (delay > 0) {
	delay--;

	if (delay <= 0)
		speed = 0;
	else
		exit;
}

timer += 1;

if (timer >= time) {
	done = true;
	timer = time;
	size = maxsize;
}

if (inverse)
	size = scr_ease_out(timer / time, 2) * maxsize;
else
	size = lerp(maxsize + 4, maxsize, scr_ease_out(timer / time, 2));
