event_inherited();

if (tongue != 0 && alarm[0] == -1) {
	tongue = scr_approach_curve(tongue, ceil(tongue), 3 + floor(tongue), 0.05);

	if (tongue == 1)
		alarm[0] = 15;
}

if (alarm[0] == 14) {
}

if (tongue == 2)
	tongue = 0;
