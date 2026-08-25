with (ferrol) {
	if (myinteract == 3) {
		scr_flag_set_ext(1762, 1, 1, 2);

		if (!bought) {
			global.interact = 1;
			scr_cutscene_make();
			scr_maincharacters_actors();
			var kr1 = kr_actor;
			var su1 = su_actor;
			var ra1 = ra_actor;
			var kr2 = findspriteinfo(spr_krisu_dark, "NPCs");
			var su2 = {
				x: kr2.x + 42,
				y: kr2.y - 16
			};
			var ra2 = {
				x: kr2.x + 94,
				y: kr2.y - 12
			};
			c_sel(kr);
			var kwait = c_walkto_straight(kr1, kr2, 6, 0, "u");
			c_sel(su);
			var swait = c_walkto_straight(su1, su2, 6, 0, "u");
			c_sel(ra);
			var rwait = c_walkto_straight(ra1, ra2, 6, 0, "u");
			c_wait(max(kwait, swait, rwait) + 1);
			c_actortokris();
			c_actortocaterpillarstill();
			c_terminatekillactors();
			myinteract = 3.1;
		} else {
			global.interact = 1;
			myinteract = 40;
		}
	}

	if (myinteract == 3.1 && !instance_exists(obj_cutscene_master)) {
		with (obj_caterpillarchara) {
			scr_caterpillar_interpolate(name);
			scr_caterpillar_facing_single(name, "u");
		}

		scr_speaker("no_name");
		msgsetloc(0, "* AHUH^1! I realized being a cave hermit means you don't really meet people./", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_52_0");
		msgnextloc("* Now that you have met me^1, I'll show up here as well!/", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_53_0");

		if (talked || obj_dw_fcastle_pinkroom_ferrol.cliffs) {
			scr_speaker("no_name");
			msgsetloc(0, "* Feel my technique?/", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_58_0");
		}

		var opt1 = stringsetloc("Locate#Pink Coins#(50 F$)", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_61_0");
		var opt2 = stringsetloc("Do Not", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_62_0");
		scr_readychoicer(opt1, opt2);

		if (global.lang == "ja")
			scr_choiceradjust(10);

		d_make();
		talked++;
		myinteract = 4;
	}

	if (myinteract == 4 && global.choice != -1) {
		if (global.choice == 0) {
			k_d(3);

			if (haveallcoins) {
				scr_speaker("no_name");
				msgsetloc(0, "* What!^1? There are NO PINK COINS left...!/", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_79_0");
				msgnextloc("* That's GREAT^1. I think I was ALLERGIC to those../%", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_80_0");

				with (marker)
					sprite_index = spr_npc_ferroll_shock;

				scr_msgno_func(1, function() {
					with (marker)
						sprite_index = spr_npc_ferroll_embarassed;
				});
				d_make();
				myinteract = 99;
			} else if (global.flag[1411] < 50) {
				scr_speaker("no_name");
				msgsetloc(0, "* You don't have enough FLOWERY DOLLARS!?/", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_94_0");
				msgnextloc("* Try seeking the BREAD CHEF^1, he has many forms of DOUGH./%", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_95_0");
				marker.sprite_index = spr_npc_ferroll_sad;
				scr_msgno_func(1, function() {
					with (marker) {
						sprite_index = spr_npc_ferroll_idle;
						image_index = round(image_index);
						image_speed = 1/15;
					}
				});
				d_make();
				myinteract = 99;
			} else {
				bought = true;
				coincheck();
				global.flag[1411] -= 50;
				scr_speaker("no_name");
				msgsetloc(0, "* Ha^1! Locating PINK METAL..^1. now^1, THIS is something I can do!/", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_113_0");
				msgnextloc("* A-choo!!!../%", "obj_dw_fcastle_pinkroom_slash_Other_17_gml_114_0");
				d_make();
				myinteract = 20;
				timer = 0;
			}
		} else {
			k_d();
			myinteract = 99;
		}
	}

	if (myinteract == 20 && !d_ex()) {
		myinteract = 21;
		timer = 1;
	}

	if (myinteract == 21) {
		timer++;

		if (timer == 2) {
			mus_volume(global.currentsong[1], 0, 6);

			with (scr_marker_fancy(0, 0, 6500)) {
				con = 0;
				depth = 900010;
				alf = 0;
				timer = 0;

				draw_func = function() {
					timer = obj_dw_fcastle_pinkroom_ferrol.ferrol.timer;
					var anim1 = 40;
					image_blend = c_black;

					if (timer <= anim1)
						alf = lerp_out_cubic(0, 1, timer / anim1);

					if (timer > anim1)
						alf = lerp_out_cubic(1, 0, (timer - anim1) / 30);

					draw_sprite_ext(spr_pxwhite, 0, 0, 0, room_width, room_height, 0, image_blend, clamp(alf, 0, 1) * 0.7);

					if (timer > (anim1 + 30))
						instance_destroy();
				};
			}
		}

		if (timer < 33)
			sprite_set(marker, 3241, undefined, lerp_inout_cubic(0.125, 0.625, timer / 33));

		if (timer == 33)
			sprite_set(marker, 6030, 0, 0);

		if (timer == 37) {
			snd_play(snd_wing);
			sprite_set(marker, 6030, 1);
		}

		if (timer == 39) {
			snd_play(snd_metal_hit_strong);
			snd_play(snd_metalhit);
			sprite_set(marker, 6030, 2);
			scr_make_ripple(x + 110, y + 94, 29, 4267129, 960, 4, 80, 900000, undefined, undefined, undefined, 6, 1.5);
			scr_make_ripple(x + 110, y + 94, 30, 9472767, 960, 4, 20, 900000, undefined, undefined, undefined, 6, 1.5);
			scr_make_ripple(x + 110, y + 94, 31, 15330047, 768, 15, 20, 900000, undefined, undefined, undefined, 6, 1.5);

			with (obj_ripples) {
				blend = #010000;
				image_alpha = 0.9;
			}
		}

		if (timer == 41)
			sprite_set(marker, 6030, 3);

		if (timer == 43)
			sprite_set(marker, 6030, 4);

		if (timer == 45)
			sprite_set(marker, 6030, 5);

		if (timer == 75)
			mus_volume(global.currentsong[1], 1, 30);

		if (timer == 105)
			myinteract = 40;
	}

	if (myinteract == 40) {
		scr_speaker("no_name");
		coincheck();
		var gardenstr = stringsetsubloc("* ~1 in GARDEN.", string(4 - gardencount), "obj_dw_fcastle_pinkroom_slash_Other_17_gml_215_0");
		var cliffstr = stringsetsubloc("* ~1 in CLIFF.", string(4 - cliffscount), "obj_dw_fcastle_pinkroom_slash_Other_17_gml_216_0");
		var castlerstr = stringsetsubloc("* ~1 in CASTLE EAST.", string(7 - fcastlercount), "obj_dw_fcastle_pinkroom_slash_Other_17_gml_217_0");
		var castlelstr = stringsetsubloc("* ~1 in CASTLE WEST.", string(2 - fcastlelcount), "obj_dw_fcastle_pinkroom_slash_Other_17_gml_218_0");
		var castletstr = stringsetsubloc("* ~1 at TOP OF CASTLE.", string(2 - fcastletcount), "obj_dw_fcastle_pinkroom_slash_Other_17_gml_219_0");
		var locs = [];

		if (gardencount < 4)
			array_push(locs, gardenstr);

		if (cliffscount < 4)
			array_push(locs, cliffstr);

		if (fcastlercount < 7)
			array_push(locs, castlerstr);

		if (fcastlelcount < 2)
			array_push(locs, castlelstr);

		if (fcastletcount < 2)
			array_push(locs, castletstr);

		var count = array_length(locs);
		var bonus = "";

		if (count == 1)
			bonus = "%";

		msgset(0, locs[0] + "/" + bonus);

		for (var i = 1; i < count; i++) {
			bonus = "";

			if ((i + 1) == count)
				bonus = "%";

			msgnext(locs[i] + "/" + bonus);
		}

		d_make();
		myinteract = 99;
	}

	if (myinteract == 99 && !d_ex()) {
		scr_caterpillar_interpolate("all");

		with (marker) {
			sprite_index = spr_npc_ferroll_idle;
			image_index = round(image_index);
			image_speed = 1/15;
		}

		myinteract = 0;
		global.interact = 0;
	}
}
