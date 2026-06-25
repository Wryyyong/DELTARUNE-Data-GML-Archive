if (!init) {
	init = 1;
	var musname = mus_get_name();

	if (musname != "piano_ambience.ogg") {
		if (musname != "")
			snd_free(global.currentsong[0]);

		global.currentsong[0] = snd_init("piano_ambience.ogg");
		global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
	} else {
		snd_volume(global.currentsong[1], 1, 0);
	}

	if (global.lang == "ja") {
		with (obj_plat_asset) {
			if (sprite_index == spr_dw_garden_exit)
				sprite_index = spr_dw_garden_exit_ja;
		}
	}
}

with (obj_shortcut_door) {
	depth = 1400000;
	image_blend = c_gray;

	with (weirdlight)
		image_alpha = 0;
}

if (!instance_exists(obj_plat_player))
	exit;

with (obj_plat_player) {
	if (!dashing)
		can_jump = true;

	if (dashing) {
		if (image_xscale < 0 && scr_trigcheck_ext("disable_control_left", self))
			can_jump = false;

		if (image_xscale > 0 && scr_trigcheck_ext("disable_control_right", self))
			can_jump = false;
	}
}
