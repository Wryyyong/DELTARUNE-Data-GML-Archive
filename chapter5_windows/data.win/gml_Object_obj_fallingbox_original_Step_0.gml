h_spd = scr_approach(h_spd, -6, 0.125);
v_spd *= 0.99;
_h += h_spd;
_v += v_spd;

while (abs(_h) >= 1) {
	if (place_meeting(x + sign(h_spd), y, obj_heart))
		obj_heart.x += sign(h_spd);

	x += sign(h_spd);
	_h -= sign(_h);
}

while (abs(_v) >= 1) {
	if (place_meeting(x, y + sign(v_spd), obj_heart))
		obj_heart.y += sign(v_spd);

	y += sign(v_spd);
	_v -= sign(_v);
}
