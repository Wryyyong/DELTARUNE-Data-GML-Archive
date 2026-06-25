switch (sprite_index) {
	case spr_kris_plat_slash_ground:
	case spr_kris_plat_slash_air:
		if (image_index == clamp(image_index, 4.5, 5) || image_index == clamp(image_index, 7.5, 8)) {
			sprite_index = spr_kris_plat_idle;
			image_index = 0;
		}

		break;
}

if (depth_type == 0) {
	scr_depth();
} else if (depth_type == 1) {
	scr_plat_depthcast();
	depth_type = -1;
}

switch (fallmode) {
	case 1:
		var _fallcue = instance_place(x, y, obj_platswap_fallcue);

		if (vspeed < 20)
			vspeed += 1;

		sprite_index = sprFall;
		mask_index = spr_krisd_dark;

		if (instance_exists(_fallcue)) {
			if (_fallcue.depth_behind != -4)
				depth = _fallcue.depth_behind + 100;
		}

		if (!instance_place(x, y, obj_solidblock) && !_fallcue && y >= 0) {
			fallmode = 2;
			alarm[0] = 10;
			snd_play_pitch(snd_noise, 1.2);
			vspeed = 0;
			sprite_index = sprLand;
			image_speed = 0;
			image_index = 1;
		}

		break;

	case 2:
		vspeed = 0;
		break;
}
