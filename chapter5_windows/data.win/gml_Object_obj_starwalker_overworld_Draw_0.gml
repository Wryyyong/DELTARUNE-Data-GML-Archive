bodyfacing = 0;

if (attackcon < 2) {
	if (bodyfacing == 0)
		xmake = -2;

	if (bodyfacing == 2)
		xmake = 2;
}

bounce = sin(siner / 5);
wing_index += (0.2 + abs(bounce / 8));

if (attackcon == 0)
	siner += 1;

if (attackcon == 2) {
	shkx = random(shakefactor);
	shky = random(shakefactor);

	if (shakefactor > 0)
		shakefactor -= 1;
}

draw_starwalker();
