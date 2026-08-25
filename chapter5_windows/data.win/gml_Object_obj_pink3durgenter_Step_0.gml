event_inherited();
life_time++;

if (life_time == 20)
	snd_play(snd_electroshock);

if (life_time == 30)
	active = 1;

if (pattern_time > 0)
	pattern_time -= (1/15);

var i = 0;

do {
	array_frame[i] += 1;

	if (array_frame[i] >= 2 && array_frame[i] < 3) {
		if (irandom(59) != 0)
			array_frame[i] -= 2;
	}

	if (array_frame[i] >= image_number)
		array_frame[i] -= image_number;

	i++;
} until ((i * dir_add) >= 360);
