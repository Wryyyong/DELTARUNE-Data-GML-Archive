if (!init) {
	init = 1;

	with (obj_castlereflect_manager)
		add_reflection(other.npc_sign_right.marker);

	with (obj_plat_antisoftlock_zone) {
		conversation = 1;

		on_softlock_detected = function() {
			with (obj_dw_fcastle_sidepuzzle) {
				if (stuckcon == 0) {
					stuckcon = 1;
					stucktimer = 0;
				}
			}
		};

		on_exit_softlock_zone = function() {
			with (obj_dw_fcastle_sidepuzzle) {
				if (stuckcon == 2) {
					stuckcon = 3;
					stucktimer = 0;
				}
			}
		};
	}

	with (obj_plat_stringed_object) {
		if (extflag == "signery") {
			on_hit = function() {
				snd_play_flowery(678);
				obj_dw_fcastle_sidepuzzle.signcon = 1;
				obj_dw_fcastle_sidepuzzle.sign_x = x;
				obj_dw_fcastle_sidepuzzle.sign_y = y;
				broken = true;

				with (attached_object)
					instance_destroy();
			};
		}
	}

	var signery_state = 0;

	if (scr_flag_get_ext(_ROOM_FLAG, _BIT_SIGNERY, 1))
		signery_state = 1;

	if (signery_state != 0) {
		with (obj_plat_stringed_object) {
			if (extflag == "signery") {
				broken = true;

				with (attached_object)
					instance_destroy();
			}
		}

		if (!scr_flag_get_ext(_ROOM_FLAG, _BIT_SIGN_EXPLODED)) {
			with (npc_sign_right) {
				marker.visible = true;
				scr_delay_var("x", x, 3);
			}
		}
	}
}

if (stuckcon == 1) {
	if (!global.pause_plat) {
		stucktimer++;

		if (stucktimer == 60) {
			stuckcon = 2;
			stucktimer = 0;

			with (obj_plat_block) {
				if (extflag == "shadowplatform" || extflag == "shadowplatform_malleable")
					mask_index = spr_plat_blankmask;
			}

			with (obj_shadowplatformController)
				scr_lerpvar("plat_alpha", 1, 0.3, 5);
		}
	}
} else if (stuckcon == 2) {
	if (!i_ex(obj_plat_player)) {
		stuckcon = 0;

		with (obj_shadowplatformController)
			scr_lerpvar("plat_alpha", 0.3, 1, 5);
	}
} else if (stuckcon == 3) {
	if (i_ex(obj_plat_player)) {
		stuckcon = 0;

		with (obj_shadowplatformController) {
			scr_lerpvar("plat_alpha", 0.3, 1, 5);
			refresh_blocks = true;
		}
	}
}

if (signcon == 1) {
	signcon = 2;
	scr_flag_set_ext(_ROOM_FLAG, _BIT_SIGNERY, 1);
	signmarker = instance_create(sign_x, sign_y, obj_marker);

	with (signmarker) {
		hspeed = 4;
		vspeed = -5;
		gravity = 1.8;
		friction = 0.1;
		sprite_index = spr_fcastle_signery_hanging;
		image_speed = 0;
		scr_darksize();
		scr_plat_make_pauseable();
	}
}

if (ralseicon == 0 && scr_trigcheck_ext("ralseitalk", 910)) {
	ralseicon = 1;
	scr_flag_set_ext(_ROOM_FLAG, _BIT_RALSEITALK, 1);
	scr_speaker("ralsei");
	msgsetsubloc(0, "\\EK* This seems..^1. optional?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_sidepuzzle_slash_Step_0_gml_115_0");
	d_make_plat(0, 1);
}

if (signcon == 2) {
	if (!global.pause_plat) {
		signcontimer++;

		with (signmarker)
			scr_afterimage().image_alpha = 0.3;

		signmarker.image_angle += signmarker.hspeed;

		if (signmarker.y >= npc_sign_right.y) {
			with (npc_sign_right) {
				x += 1000;
				marker.visible = true;
			}

			snd_play(snd_bump, 1, 1.3);

			with (signmarker)
				instance_destroy();

			signcon = 3;
		}
	}
}

with (npc_sign_right) {
	if (instance_exists(obj_plat_player))
		marker.depth = 1389200;
	else
		scr_depth(marker);
}

if (explode == 1 && !d_ex()) {
	global.interact = 1;

	if (global.flag[1391] == 1) {
		explode = 3;
	} else {
		explode = 2;
		snd_play_flowery(125);
		scr_delay_var("explode", 3, 40);
	}
}

if (explode == 3) {
	explode = 4;
	scr_delay_var("explode", 5, 30);

	with (npc_sign_right) {
		marker.visible = false;

		with (instance_create(x + 20, y + 20, obj_animation)) {
			sprite_index = spr_realisticexplosion;
			snd_play(snd_badexplosion);
		}

		x -= 1000;
	}
}

if (explode == 5) {
	global.flag[7] = 0;
	global.interact = 0;
	explode = 6;
	scr_flag_set_ext(_ROOM_FLAG, _BIT_SIGN_EXPLODED, 1);
}

with (obj_plat_follower) {
	if (is_platform_mode > 0) {
		if (scr_plat_standing_on("kr", platform))
			other.stood_on_ralsei_memory = true;
	}
}

if (!coin_collected && scr_flag_get_ext(obj_dw_fcastle_sidepuzzle._ROOM_FLAG, 5)) {
	coin_collected = true;
	scr_flag_set_ext(_ROOM_FLAG, _BIT_STOOD_RALSEI, stood_on_ralsei_memory);
	stood_on_ralsei = stood_on_ralsei_memory;
}
