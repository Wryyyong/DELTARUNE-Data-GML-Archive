if (!init) {
	init = 1;

	if (global.flag[1899] == 1) {
		with (obj_plat_asset) {
			if (sprite_index == spr_mazecheese) {
				sprite_index = spr_cheese_smallening;
				image_index = 2;
			}
		}
	}
}

if (global.pause_plat)
	exit;

timer++;

if (!instance_exists(npc_struggler)) {
	with (obj_plat_hbx) {
		with (instance_place(x, y, obj_plat_asset)) {
			if (sprite_index == spr_mazecheese) {
				sprite_index = spr_cheese_smallening;
				image_index = 2;
				snd_play(snd_splat, 0.8, 2);
				global.flag[1899] = 1;
			}
		}
	}
}

with (npc_struggler) {
	if ((other.timer % 120) < 60) {
		if (marker.image_angle != 0) {
			marker.image_angle = scr_approach(other.image_angle, 0, 2);
			y = y_plat;
		}

		marker.depth = depth;
		marker.sprite_index = spr_npc_windstruggler_walk;
		marker.image_speed = 0.25;
		y = scr_approach(y, y_plat, 2);
		marker.image_angle = scr_approach(marker.image_angle, 0, 2);

		if ((other.timer % 8) == 4)
			scr_lerpvar("x", x, x + 8, 3);
	} else {
		var tt = ((other.timer % 120) - 60) / 30;
		x = scr_approach(x, marker.xstart, tt);
		y = scr_approach(y, y_plat + 5, 0.5);
		marker.image_angle = scr_approach(marker.image_angle, 5, 0.5);
		marker.image_speed = 0.5;
		marker.sprite_index = spr_npc_windstruggler_struggle;
	}
}
