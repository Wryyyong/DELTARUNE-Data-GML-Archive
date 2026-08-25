if (keyboard_check(ord("Q")))
	pos -= 0.01;

if (keyboard_check(ord("W")))
	pos += 0.01;

pos = clamp(pos, -1, 1);
