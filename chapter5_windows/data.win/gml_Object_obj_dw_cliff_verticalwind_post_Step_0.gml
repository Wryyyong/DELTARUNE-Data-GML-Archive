if (!init) {
	init = 1;
	fromverticalclimb = obj_mainchara.y > (0.8 * room_height);

	if (fromverticalclimb)
		snd_play(snd_jump);
}

if (fromverticalclimb) {
	fromverticalclimb = 0;
	con = 1;
}

if (con == 1) {
	obj_mainchara.cutscene = 1;
	var kris = 1200;
	kris.freeze = true;
	kris.fun = true;
	global.flag[7] = 1;
	var jumptime = 42;
	var krmarker = scr_heromarker("kr", "jump");
	var ramarker = scr_heromarker("ra", "jump");
	var sumarker = scr_heromarker("su", "jump");
	var cx = clamp(krmarker[0] - 300, 0, room_width - 640);
	var cy = clamp(krmarker[1] - 200, 0, room_height - 480);
	camerax_set(cx);
	cameray_set(cy);
	var jumpstrength = 12;

	with (obj_caterpillarchara) {
		visible = 0;

		if (name == "susie") {
			scr_delay_var("x", sumarker[0], jumptime);
			scr_delay_var("y", sumarker[1], jumptime);
			var jumpmarker = scr_marker_ext(x, y, spr_susie_dw_jump_ball, 2, 2, 0.25, 0, c_white, obj_mainchara.depth);

			with (jumpmarker) {
				scr_jump_to_point(sumarker[0], sumarker[1], jumpstrength, jumptime);
				scr_doom(self, jumptime);
			}
		} else {
			scr_delay_var("x", ramarker[0], jumptime);
			scr_delay_var("y", ramarker[1], jumptime);
			var jumpmarker = scr_marker_ext(x, y, spr_ralsei_jump_ball, 2, 2, 0.25, 0, c_white, obj_mainchara.depth);

			with (jumpmarker) {
				scr_jump_to_point(ramarker[0], ramarker[1], jumpstrength, jumptime);
				scr_doom(self, jumptime);
			}
		}
	}

	with (kris) {
		visible = 0;
		var jumpmarker = scr_marker_ext(x, y, spr_kris_jump_ball_fixed, 2, 2, 0.25, 0, c_white, obj_mainchara.depth);
		scr_delay_var("x", krmarker[0], 16);
		scr_delay_var("y", krmarker[1], 16);

		with (jumpmarker) {
			scr_jump_to_point(krmarker[0], krmarker[1], jumpstrength, jumptime);
			scr_doom(self, jumptime);
		}
	}

	con = 2;
	scr_delay_var("con", 3, jumptime);
} else if (con == 3) {
	var getuptime = 15;

	with (instance_create(obj_mainchara.x - 6, obj_mainchara.y - 2, obj_marker)) {
		sprite_index = spr_kris_dw_landed;
		image_speed = 0;
		depth = obj_mainchara.depth;
		scr_darksize();
		snd_play(snd_noise);
		scr_addtosunshadows(id, undefined, true);
		scr_lerpvar("image_index", 0, 2, getuptime, 1, "in");
		scr_doom(self, getuptime + 2);
	}

	with (obj_caterpillarchara) {
		with (instance_create(x - 6, y - 2, obj_marker)) {
			if (other.name == "ralsei")
				sprite_index = spr_ralsei_kneel_serious;
			else
				sprite_index = spr_susie_dw_landed;

			image_speed = 0;
			depth = other.depth;
			scr_darksize();
			scr_addtosunshadows(id, undefined, true);
			__sunshadow_y_offset = 4;
			scr_lerpvar("image_index", 0, 2, getuptime, 1, "in");
			scr_doom(self, getuptime + 2);
		}
	}

	con = 3.1;
	global.facing = 0;
	scr_delay_var("con", 4, getuptime + 2);
} else if (con == 4) {
	with (obj_mainchara)
		visible = true;

	with (obj_caterpillarchara)
		visible = true;

	global.interact = 0;
	obj_mainchara.freeze = false;
	obj_mainchara.cutscene = false;
	obj_mainchara.fun = false;
	global.flag[7] = 0;
	scr_caterpillar_interpolate("all");
	con = 5;
}
