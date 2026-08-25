var _delay = quick ? 30 : 80;

if (fightcon == 0 && i_ex(obj_encounterbasic)) {
	if (obj_encounterbasic.counttimer < 9 && obj_encounterbasic.fightcon == 1)
		obj_encounterbasic.counttimer = 9;

	if (quick)
		scr_debug_print("Quick transition");

	with (obj_towery_orbiter) {
		if (hero == 0) {
			sprite_index = spr_krisb_intro;
			image_speed = 0.5;
			scr_var_delayed("sprite_index", 2188, 35);
		}

		if (hero == 1) {
			sprite_index = spr_susieb_attack;
			image_speed = 0.5;
			scr_var_delayed("image_speed", 0, 10);
		}

		if (hero == 2) {
			xoff = xoffset[hero];
			yoff = yoffset[hero];
			sprite_index = spr_ralsei_begin_battle_serious;
			image_speed = 0.5;
			scr_var_delayed("sprite_index", 2448, 32);
		}
	}

	fightcon = 1;
}

if (con >= 0) {
	with (obj_flowery_towery_pillars) {
		if (!visible)
			visible = true;

		active = true;
	}

	var _tower = 919;
	var _towerscroll = 3600;

	if (!i_ex(obj_towery_orbiter)) {
		with (instance_create(0, 0, obj_towery_orbiter))
			visible = false;

		with (instance_create(0, 0, obj_towery_orbiter)) {
			sprite_index = spr_susieb_idle_serious;
			hero = 1;
			rotation += 60;
			visible = false;
		}

		with (instance_create(0, 0, obj_towery_orbiter)) {
			sprite_index = spr_ralsei_idle_mad;
			hero = 2;
			rotation += 120;
			visible = false;
		}

		with (obj_towery_orbiter)
			duration = _delay;
	}

	if (con == 0) {
		with (obj_towery_orbiter) {
			height = 0;
			con = 0;
			prog = 0;
		}
	}

	if (con == 1) {
		with (obj_towery_orbiter) {
			con = 1;
			_tower.height = -_towerscroll;
			_tower.spin = 0;
			prog = 0;
			_tower.petals = true;
			_tower.rotation = 0;

			with (obj_towery_particle)
				instance_destroy();

			if (hero == 0) {
				xoff = xoffset[hero] - 1;
				yoff = yoffset[hero] - 4;
				sprite_index = spr_kris_idleu_windr;
			}

			if (hero == 1) {
				xoff = xoffset[hero] - 7;
				yoff = yoffset[hero] + 1;
				sprite_index = spr_susie_idleu_windr;
			}

			if (hero == 2) {
				xoff = xoffset[hero] - 13;
				yoff = yoffset[hero] - 7;
				sprite_index = spr_ralsei_idleu_windr;
			}
		}
	}

	if (con == 2) {
		var _quickly = other.quick;

		with (_tower) {
			height = -_towerscroll;

			if (other.quick)
				scr_lerpvar("spin", 0, 1, 80, 2, "inout");
			else
				scr_lerpvar("spin", 0, 4, 80, 2, "inout");

			scr_lerpvar("height", -_towerscroll, 0, _delay + 80, 2, "inout");
			petals = true;
			scr_var_delay("petals", false, _delay + 80);
		}

		with (obj_towery_orbiter) {
			scr_var_delayed("visible", true, 1);
			var _hold = _quickly ? 10 : 40;

			if (hero == 0) {
				sprite_index = spr_kris_idleu_windr;
				scr_var_delayed("sprite_index", 2156, _hold);
			} else if (hero == 1) {
				sprite_index = spr_susie_idleu_windr;
				scr_var_delayed("sprite_index", 2258, _hold);
			} else if (hero == 2) {
				sprite_index = spr_ralsei_idleu_windr;
				scr_var_delayed("xoff", 0, _hold);
				scr_var_delayed("yoff", -6, _hold);
				scr_var_delayed("sprite_index", 6491, _hold);
			}

			if (other.quick) {
				quick = true;
				scr_delay_var("con", 2, 20);
			} else {
				scr_delay_var("con", 2, 40);
			}

			con = 1;
			prog = hero * -4;
		}
	}

	if (con == 3) {
		_tower.height = 0;
		_tower.spin = 1;

		with (obj_towery_orbiter) {
			prog = 120;
			con = 2;
			distance = 300;
			init = false;
		}
	}

	con = -1;
}

with (obj_encounterbasic) {
	for (var i = 0; i < array_length(c); i++) {
		with (c[i])
			visible = 0;
	}
}
