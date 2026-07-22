if (paused || custom_paused)
	exit;

if (parallax_depth != 0)
	exit;

if (hit <= 0 && hp > 0 && contact_damage > 0 && !other.hurt && !other.invincible) {
	var _knockback = 5 + speedboost;
	snd_play(snd_punchmed);
	var dirsign = 1;

	with (other) {
		dirsign = sign(x - other.x);
		do_kb = true;
		hurt_type = 1;
		get_hurt(40, dirsign * _knockback, -8, other.contact_damage);
		do_hitstop(4);

		with (scr_plat_vfx(7343)) {
			image_xscale = choose(1, -1);
			image_yscale = choose(1, -1);
			image_angle = choose(0, 90, 180, 270);
		}
	}

	snd_play(snd_jump, 1, 0.95);

	if (hspeed != 0) {
		hspeed = -dirsign * abs(hspeed);
		vspeed = -4;
		squishtimer = 1;
	} else {
		hspeed = -dirsign * abs(hspeed);
		vspeed = -4;
		squishtimer = 1;
		timer = 0;
	}
}
