if (image_index == 5) {
	if (image_angle == 0)
		image_angle = 45;
	else
		image_angle = 0;

	image_index = 0;
}

repeat (spd) {
	x += lengthdir_x(1, direction);
	y += lengthdir_y(1, direction);
	inst = instance_create_depth(x + 1, y + 1, depth + 1, obj_sharefood_act_particle);
}

direction -= 4;
timer++;

if (timer == 14) {
	with (obj_pink_enemy) {
		scr_dokiadd(myself, scr_item_to_doki(sharefood_item_number));
		ha = instance_create(x, y, obj_dokiheal_anim);
		ha.target = id;

		if (scr_item_to_doki(sharefood_item_number) == 0) {
			with (obj_pink_enemy) {
				idlesprite = spr_pink_front_angry;
				snd_play(snd_pink_throw2);
				ha.heartcount = 0;
			}
		}

		if (scr_item_to_doki(sharefood_item_number) == 1) {
			with (obj_pink_enemy) {
				idlesprite = spr_pink_front_sweat;
				snd_play(snd_pink_gasp);
				ha.heartcount = 1;
			}
		}

		if (scr_item_to_doki(sharefood_item_number) == 2) {
			with (obj_pink_enemy) {
				idlesprite = spr_pink_front_sweat;
				snd_play(snd_pink_gasp);
				ha.heartcount = 2;
			}
		}

		if (scr_item_to_doki(sharefood_item_number) == 3) {
			with (obj_pink_enemy) {
				idlesprite = spr_pink_front_sweat;
				snd_play(snd_pink_gasp);
				ha.heartcount = 3;
			}
		}

		if (scr_item_to_doki(sharefood_item_number) == 4)
			ha.heartcount = 4;

		if (scr_item_to_doki(sharefood_item_number) == 15)
			ha.heartcount = 5;
	}

	instance_destroy();
}
