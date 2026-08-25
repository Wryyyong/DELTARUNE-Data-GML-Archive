if (!init) {
	init = 1;

	with (obj_orange_puppet)
		puppet.y = 999;

	if (scr_flag_get_ext(1318, 1)) {
	}

	with (obj_plat_fusumawall)
		parallax = 0.1;

	if (!orange_exists) {
		with (obj_orange_puppet)
			instance_destroy();
	}
}

if (con == 1) {
	contimer++;

	if (contimer == 120) {
		contimer = 0;
		con = 2;
		var pos = {
			x: 560,
			y: 110
		};
		make_orange_bubble(stringsetloc("Ha, chibbies wanna#ride the chu-chu!?", "obj_dw_fcastle_trainroom_slash_Step_0_gml_19_0"), pos);
		orangeBehaviors[0]();
	}
}

with (npc_floradinn) {
	scr_plat_depthcast();
	depth += 100;
}

if (con == 3) {
	contimer++;

	if (contimer == 220) {
		with (orange_bubble)
			instance_destroy();

		with (flora_bubble)
			instance_destroy();

		with (obj_trigger) {
			if (extflag == "orange")
				instance_destroy();
		}

		with (obj_plat_follower) {
			restore_animation();
			init_caterpillarmode();
			important = false;
		}
	}

	if (contimer == 480 && orange_exists) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\Ed* ..^1. was somebody saying something?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_43_0");
		scr_anyface_next("susie", "C");
		msgnextsubloc("\\EC* Huh^1? I didn't hear anything./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_45_0");
		d_make_plat(0, 4, undefined, undefined);
	}
}

if (con >= 3 || !advance_conversation_timer)
	exit;

con = 2;
conversation_timer++;

if (conversation_timer >= 45 && !d_plat_exists(4)) {
	conversation_progress++;
	scr_script_delayed(function(arg0, arg1) {
		with (arg0)
			instance_destroy();

		with (arg1)
			instance_destroy();
	}, 30, orange_bubble, flora_bubble);

	if (conversation_progress == 1) {
		var pos = {
			x: 570,
			y: 98
		};
		make_orange_bubble(stringsetloc("Heheh, SO lame!!#Everyone on the#LAME TRAIN!!!", "obj_dw_fcastle_trainroom_slash_Step_0_gml_60_0"), pos);

		with (obj_dw_fcastle_trainroom)
			orangeBehaviors[0]();

		conversation_timer = -160;
	}

	if (conversation_progress == 2) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\EA* This rules.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_65_0");
		d_make_plat(0, 4, undefined, undefined);

		with (obj_plat_follower) {
			if (name == "susie")
				force_animation(6048);
		}

		var delay = 60;
		delay_function(function() {
			var pos = {
				x: 656,
				y: 236
			};
			make_orange_bubble(stringsetloc("It doesn't.", "obj_dw_fcastle_trainroom_slash_Step_0_gml_72_0"), pos);

			with (obj_dw_fcastle_trainroom)
				orangeBehaviors[1]();
		}, delay);
		conversation_timer = -60;
	}

	if (conversation_progress == 3) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EH* I chu-chu-choose you^1, Susie!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_77_0");
		d_make_plat(0, 4, undefined, undefined);

		with (obj_plat_follower) {
			if (name == "susie") {
				force_animation(602);
			} else {
				force_animation(5973);
				sprite_offset_y -= 4;
			}
		}

		var delay = 60;
		delay_function(function() {
			var pos = {
				x: 632,
				y: 154
			};
			make_orange_bubble(stringsetloc("Guys, what are you#talking about!?", "obj_dw_fcastle_trainroom_slash_Step_0_gml_87_0"), pos);

			with (obj_dw_fcastle_trainroom)
				orangeBehaviors[2]();
		}, delay);
	}

	if (conversation_progress == 4) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\EA* Thanks^1, man^1. I never been^1, pff...", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_91_0");
		msgnextsubloc("\\E9* Chu-chu-choosed before.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_92_0");
		d_make_plat(0, 4, undefined, undefined);

		with (obj_plat_follower) {
			if (name == "susie") {
				force_animation(633);
			} else {
				force_animation(5973);
				sprite_offset_y -= 4;
			}
		}

		var delay = 180;
		delay_function(function() {
			var pos = {
				x: 632,
				y: 154
			};
			make_orange_bubble(stringsetloc("What's#chu-chu-choosing?", "obj_dw_fcastle_trainroom_slash_Step_0_gml_102_0"), pos);

			with (obj_dw_fcastle_trainroom)
				orangeBehaviors[3]();
		}, delay);
	}

	if (conversation_progress == 5) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\E2* Kris^1, you're also a chu-chu-chosen.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_106_0");
		msgnextsubloc("\\E1* Shall I..^1. choose you?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_107_0");
		d_make_plat(0, 4, undefined, undefined);

		with (obj_plat_follower) {
			if (name == "susie") {
				force_animation(603);
			} else {
				force_animation(7411);
				sprite_offset_y -= 4;
			}
		}

		var delay = 60;
		delay_function(function() {
			var pos = {
				x: 556,
				y: 114
			};
			make_orange_bubble(stringsetloc("Floradinn,#tell me what's#up with them!?", "obj_dw_fcastle_trainroom_slash_Step_0_gml_117_0"), pos);

			with (obj_dw_fcastle_trainroom)
				orangeBehaviors[4]();
		}, delay);

		if (orange_exists) {
			delay = 120;
			delay_function(function() {
				var pos = {
					x: 536,
					y: 264
				};
				make_flora_bubble(stringsetloc("Uhh, I dunno.#Probably about flowers?", "obj_dw_fcastle_trainroom_slash_Step_0_gml_119_0"), pos);
			}, delay);
		}
	}

	if (conversation_progress == 6) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EG* Or should Susie be your first chu?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_124_0");
		scr_anyface_next("susie", "7");
		msgnextsubloc("\\E7* Damn^1, you think I'd be KRIS'S first chu?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_126_0");
		d_make_plat(0, 4, undefined, undefined);

		with (obj_plat_follower) {
			if (name == "susie") {
				force_animation(7010);
			} else {
				force_animation(7411);
				sprite_offset_y -= 4;
			}
		}

		var delay = 150;
		delay_function(function() {
			var pos = {
				x: 588,
				y: 126
			};
			make_orange_bubble(stringsetloc("You guys#are weird!!!", "obj_dw_fcastle_trainroom_slash_Step_0_gml_136_0"), pos);

			with (obj_dw_fcastle_trainroom)
				orangeBehaviors[5]();
		}, delay);
	}

	if (conversation_progress == 7) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\E9* Kris is probably chu-chu- choosing all over school.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_140_0");
		scr_anyface_next("ralsei", "H");
		msgnextsubloc("\\EH* Oh^1, right^1! Of course!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_trainroom_slash_Step_0_gml_142_0");
		d_make_plat(0, 4, undefined, undefined);
		con = 3;
		contimer = 0;

		with (obj_plat_follower) {
			if (name == "susie") {
				restore_animation();
				important = true;
			} else {
				restore_animation();
				important = true;
			}
		}

		scr_flag_set_ext(1318, 1, 1);
		var delay = 150;
		delay_function(function() {
			var pos = {
				x: 632,
				y: 154
			};
			leavingbubble = make_orange_bubble(stringsetloc("I'm leaving!!!", "obj_dw_fcastle_trainroom_slash_Step_0_gml_156_0"), pos);

			with (leavingbubble)
				con = 0;

			with (obj_dw_fcastle_trainroom)
				orangeBehaviors[6]();
		}, delay);
	}
}
