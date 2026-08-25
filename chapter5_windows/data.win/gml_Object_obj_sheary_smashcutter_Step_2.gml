timer++;

if (timer >= 60)
	timer++;

if (timer == 16) {
	scr_lerpvar("x", x, x + 45, 8, -1, "out");
	scr_lerpvar("y", y, obj_growtangle.y, 25, -1, "out");
	scr_lerpvar("xscale", 0, 2, 12, -1, "out");
	scr_lerpvar("yscale", 0, 1, 12, -1, "out");
	image_angle = 180;
	scr_lerpvar("image_angle", 0, 180, 28, -1, "out");
	sound_play(snd_spearrise, 0.8);
}

if (timer == 27) {
	scr_lerpvar("angle", 0, -33, 10, -1, "out");
	scr_lerpvar("x", x, x + 30, 10, -1, "inout");
	sound_play(snd_chain_extend, 0.8, 0.66);
}

if (timer == 38) {
	scr_lerpvar("angle", angle, 0, 10, -1, "in");
	scr_lerpvar("x", x, x - 120, 12, -1, "inout");
	scr_lerpvar("bladescale", 1, 1.8, 10, -1, "inout");
}

if (timer == 48) {
	shake = 2;
	scr_doom(id, 20);
	scr_lerpvar("image_alpha", 1, 0, 15);
	sound_play(snd_scytheburst, 0.4);
	var _smashcut = instance_create(obj_growtangle.x, obj_growtangle.y, obj_sheary_smashcut_attack);
	scr_bullet_inherit(_smashcut);
	_smashcut.type = type;
	_smashcut.do_flip = do_flip;
	_smashcut.difficulty = difficulty;

	if (abs(obj_heart.y - y) < 12 && global.inv < 0) {
		ti = irandom(2);

		while (ti < 3) {
			repeat (2) {
				if (global.hp[global.char[ti]] < 0 || global.char[ti] == 0)
					ti++;

				if (ti == 3)
					ti = 0;
			}

			global.inv = -1;
			target = ti;

			if (global.hp[global.char[ti]] > 0 && global.char[ti] != 0) {
				damage = floor(global.hp[global.char[ti]] / 2) + (3 * global.battledf[ti]);
				scr_damage();
			}

			ti += 3;
		}

		global.inv = global.invc * 40;
	}
}
