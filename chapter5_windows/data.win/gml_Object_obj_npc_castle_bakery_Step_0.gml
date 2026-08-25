_timer++;

if (_timer == 1) {
	with (_torso_left)
		scr_lerpvar("x", xstart - 60, xstart, 4, 2, "out");

	with (_torso_right)
		scr_lerpvar("x", xstart + 60, xstart, 4, 2, "out");
}

if (_timer == 5)
	clash_fx(240, 290);

if (_timer >= 6)
	_timer = 0;
