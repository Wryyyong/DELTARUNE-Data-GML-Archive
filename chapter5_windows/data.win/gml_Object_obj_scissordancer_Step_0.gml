dancetimer += 1;

if (init == 0)
	init = 1;

if (dancetimer >= 30 && dancetimer <= 75)
	image_index += 0.25;

if (dancetimer >= 112 && dancetimer <= 157)
	image_index -= 0.25;

if (dancetimer >= 166)
	dancetimer = 0;

if (specturn == 1) {
	if (x >= (xstart + 170) && y <= (ystart + 10)) {
		y -= vspeed;
		x -= hspeed;
		direction -= 90;
		x = xstart + 169;
	}

	if (y >= (ystart + 160)) {
		y -= vspeed;
		x -= hspeed;
		direction -= 90;
		y = ystart + 159;
	}

	if (x <= xstart) {
		y -= vspeed;
		x -= hspeed;
		direction -= 90;
		x = xstart + 1;
	}

	if (y <= ystart) {
		y -= vspeed;
		x -= hspeed;
		direction -= 90;
		y = ystart + 1;
	}
}

if (myinteract == 1 && sndcon == 0) {
	sndcon = 1;
	myinteract = 0;
} else {
	myinteract = 2;
}

if (sndcon >= 1 && sndcon <= 5) {
	sndtimer -= 1;

	if (sndtimer <= 0) {
		p = 0.5 + random(0.7);
		b = snd_play(snd_scissorbell);
		snd_pitch(b, p);
		sndcon += 1;
		sndtimer = 3;
	}
}

if (sndcon == 6) {
	sndtimer += 1;

	if (sndtimer >= 15) {
		myinteract = 0;
		sndcon = 0;
		sndtimer = 0;
	}
}

scr_depth();

if (special > 0) {
	specialtimer++;

	if (special == 1) {
		dancetimer = 0;

		if (specialcon == 0) {
			if (specialtimer < 21) {
				hspeed = -4;
				image_index += 0.4;
			}

			if (specialtimer == 21)
				hspeed = 0;

			if (specialtimer == (21 + specialmod)) {
				specialtimer = 0;
				specialcon = 1;
				vspeed = -12;
				gravity = 0.7;
				x += sprite_width;
				image_xscale = -image_xscale;
			}
		} else if (specialcon == 1 || specialcon == 3) {
			image_index = 3;

			if ((y + vspeed) >= ystart) {
				y = ystart;
				vspeed = 0;
				gravity = 0;

				if ((specialcon == 1 && specialtimer == (specialmod2 + 1)) || (specialcon == 3 && specialtimer == (specialmod + 1))) {
					specialtimer = 0;
					specialcon++;

					if (specialcon == 4)
						specialcon = 0;
				}
			} else {
				specialtimer = 0;
			}
		} else if (specialcon == 2) {
			if (specialtimer < 21) {
				hspeed = 4;
				image_index += 0.4;
			}

			if (specialtimer == 21)
				hspeed = 0;

			if (specialtimer == (21 + specialmod2)) {
				specialtimer = 0;
				specialcon = 3;
				hspeed = 0;
				vspeed = -12;
				gravity = 0.7;
				x += sprite_width;
				image_xscale = -image_xscale;
			}
		}
	} else if (special == 2) {
		if ((specialcon % 2) == 0 && specialtimer == 1) {
			used_specialmod = specialmod;
			used_specialmod2 = specialmod2;

			if (i_ex(obj_mainchara) && obj_mainchara.x < x) {
				used_specialmod = specialmod2;
				used_specialmod2 = specialmod;
			}
		}

		dancetimer = 0;

		if (specialcon == 0) {
			if (specialtimer < 21) {
				hspeed = -4;
				image_index += 0.4;
			}

			if (specialtimer == 21)
				hspeed = 0;

			if (specialtimer == (21 + used_specialmod)) {
				specialtimer = 0;
				specialcon = 1;
				vspeed = -12;
				gravity = 0.7;
				x += sprite_width;
				image_xscale = -image_xscale;
			}
		} else if (specialcon == 1 || specialcon == 3) {
			image_index = 3;

			if ((y + vspeed) >= ystart) {
				y = ystart;
				vspeed = 0;
				gravity = 0;

				if (specialtimer == (used_specialmod2 + 1)) {
					specialtimer = 0;
					specialcon++;

					if (specialcon == 4)
						specialcon = 0;
				}
			} else {
				specialtimer = 0;
			}
		} else if (specialcon == 2) {
			if (specialtimer < 21) {
				hspeed = 4;
				image_index += 0.4;
			}

			if (specialtimer == 21)
				hspeed = 0;

			if (specialtimer == (21 + used_specialmod)) {
				specialtimer = 0;
				specialcon = 3;
				hspeed = 0;
				vspeed = -12;
				gravity = 0.7;
				x += sprite_width;
				image_xscale = -image_xscale;
			}
		}
	}

	exit;
}

var _turn = instance_place(x, y, obj_rotator);

if (instance_exists(_turn)) {
	if (walltype != 19) {
		direction = (_turn.image_index * 90) - 90;
	} else {
		var right = 0;
		var down = 270;
		var left = 180;
		var up = 90;

		if (_turn.image_blend == c_red) {
			if (_turn.image_index == 0 && direction == right) {
				lastdir = direction;
				direction = down;
			} else if (_turn.image_index == 3 && direction == down) {
				lastdir = direction;
				direction = left;
			} else if (_turn.image_index == 2 && direction == left) {
				lastdir = direction;
				direction = up;
			} else if (_turn.image_index == 3 && direction == up) {
				lastdir = direction;
				direction = left;
			} else if (_turn.image_index == 0 && direction == left) {
				lastdir = direction;
				direction = down;
			} else if (_turn.image_index == 1 && direction == down) {
				lastdir = direction;
				direction = right;
			}
		}

		if (_turn.image_blend == c_fuchsia) {
			if (_turn.image_index == 2 && direction == right) {
				lastdir = 15;
				direction = up;
			}
		}

		if (_turn.image_blend == #FAFF0A) {
			if (lastdir == 15)
				direction = right;
			else
				direction = left;
		}

		if (_turn.image_blend == c_white) {
			lastdir = direction;
			direction = (_turn.image_index * 90) - 90;
		}
	}
}
