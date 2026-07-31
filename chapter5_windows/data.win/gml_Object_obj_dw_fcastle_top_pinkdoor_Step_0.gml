if (!init) {
	init = 1;

	with (obj_shortcut_door) {
		y_plat_offset = 12;
		scr_platswap_init(self, true);
		platinit = 0;
	}

	doormarker = scr_marker_fromasset(findsprite(spr_fcastle_left_twodoors_orangedoor));
	doormarker.depth = 1200400;
	doormarker.reflect_jump_y = -4;

	with (obj_castlereflect_manager) {
		with (obj_plat_asset) {
			if (sprite_index == spr_fcastle_pinkdoor)
				other.add_reflection(id);
		}

		add_reflection(1205);
	}

	if (global.flag[PINK_FLAG] > 0) {
		with (obj_plat_asset) {
			if (sprite_index == spr_fcastle_pinkdoor)
				sprite_index = spr_fcastle_pinkdoor_open;
		}

		with (obj_solidblocksized_alt)
			instance_destroy();
	} else {
		var gm = scr_genmarker("pinkdoor");
		doorinteract = instance_create(gm.x, gm.y, obj_interactable);

		with (doorinteract) {
			sprite_index = spr_pxwhite;
			visible = 0;
			image_xscale = gm.image_xscale;
			image_yscale = gm.image_yscale;
			on_interact = other.check_door;
		}
	}
}

if (myinteract == 3 && !instance_exists(obj_dialoguer)) {
	global.interact = 0;

	with (obj_mainchara)
		onebuffer = 5;

	myinteract = 0;
}

if (cutscenecon == 1) {
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	cutscenecon = 2;
	c_speaker("no_name");
	c_msgsetloc(0, "* (It's a mysteriously colored door...)/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_55_0");
	c_msgnextloc("* (It's locked.)/%", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_56_0");
	c_talk_wait();
	c_pannable(true);
	var krmarker = scr_heromarker("kr", "cut");
	var sumarker = scr_heromarker("su", "cut");
	var ramarker = scr_heromarker("ra", "cut");
	var krdist = point_distance(kr_actor.x, kr_actor.y, krmarker[0], krmarker[1]) / 8;
	var radist = point_distance(ra_actor.x, ra_actor.y, ramarker[0], ramarker[1]) / 8;
	var sudist = point_distance(su_actor.x, su_actor.y, sumarker[0], sumarker[1]) / 8;
	krdist = max(krdist, 1);
	radist = max(radist, 1);
	sudist = max(sudist, 1);
	c_sel(kr);
	c_walkdirect(krmarker[0], krmarker[1], krdist);
	c_sel(su);
	c_walkdirect(sumarker[0], sumarker[1], sudist);
	c_sel(ra);
	c_walkdirect(ramarker[0], ramarker[1], radist);
	var cam = findspriteinfo(spr_debug_cameraregionpreview);
	c_pan_fancy(cam.x, cam.y, max(krdist, sudist, radist) + 5);
	c_wait(max(krdist, sudist, radist) + 1);
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	c_wait(10);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EL* Huh..^1. what could be in here...?/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_85_0");
	c_facenext("susie", "6");
	c_msgnextloc("\\E6* Maybe like..^1. a secret guy?/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_87_0");
	c_sel(su);
	c_spritenext(2118);
	c_facenext("ralsei", "J");
	c_msgnextloc("\\EJ* Perhaps..^1. a brand new friend?/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_91_0");
	c_sel(ra);
	c_spritenext(7401);
	c_facenext("susie", "7");
	c_msgnextloc("\\E7* Yeah^1, maybe a new dad for Lancer?/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_95_0");
	c_sel(su);
	c_spritenext(602);
	c_facenext("ralsei", "d");
	c_msgnextloc("\\Ed* ..^1. we don't have the key^1, though./", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_99_0");
	c_sel(ra);
	c_spritenext(528, 0, 0);
	c_facenext("susie", "D");
	c_msgnextloc("\\ED* Yeah.../%", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_103_0");
	c_sel(su);
	c_spritenext(584, 0, 0);
	c_talk_wait();
	c_panobj(kr_actor, 20);
	c_wait(20);
	c_sel(kr);
	c_facing("d");
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 2 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	cutscenecon = 0;
	myinteract = 0;
	talked = true;
	scr_flag_set_ext(PROGRESS_FLAG, _DOOR_TALK_BIT, 1);
}

if (cutscenecon == 5) {
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	cutscenecon = 6;
	c_pannable(true);
	var krmarker = scr_heromarker("kr", "cut");
	var sumarker = scr_heromarker("su", "cut");
	var ramarker = scr_heromarker("ra", "cut");
	var krdist = point_distance(kr_actor.x, kr_actor.y, krmarker[0], krmarker[1]) / 8;
	var radist = point_distance(ra_actor.x, ra_actor.y, ramarker[0], ramarker[1]) / 8;
	var sudist = point_distance(su_actor.x, su_actor.y, sumarker[0], sumarker[1]) / 8;
	krdist = max(krdist, 1);
	radist = max(radist, 1);
	sudist = max(sudist, 1);
	c_sel(kr);
	c_walkdirect(krmarker[0], krmarker[1], krdist);
	c_sel(su);
	c_walkdirect(sumarker[0], sumarker[1], sudist);
	c_sel(ra);
	c_walkdirect(ramarker[0], ramarker[1], radist);
	var cam = findspriteinfo(spr_debug_cameraregionpreview);
	c_pan_fancy(cam.x, cam.y, max(krdist, sudist, radist) + 5);
	c_wait(max(krdist, sudist, radist) + 1);
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	c_wait(10);
	c_speaker("no_name");
	c_msgsetloc(0, "* (It's a mysteriously colored door...)/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_163_0");
	c_msgnextloc("* (Suddenly^1, the MysteryKey reacted...!)/%", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_164_0");
	c_talk_wait();
	c_customfunc(function() {
		with (obj_plat_asset) {
			if (sprite_index == spr_fcastle_pinkdoor) {
				with (instance_create(x, y, obj_marker)) {
					snd_play(snd_sparkle_glock);
					snd_play(snd_pink_laugh_long, 0.8, 0.7);
					scr_lerpvar("image_alpha", 1, 0, 30);
					scr_spritematch(other);
					image_speed = 0;
					depth = other.depth - 1;
				}

				repeat (6) {
					with (instance_create(random_range(bbox_left + 40, bbox_right - 40), random_range(bbox_top + (0.5 * sprite_height), bbox_bottom), obj_marker)) {
						depth = other.depth - 2;
						sprite_index = spr_bellsparkle;
						image_speed = random_range(0.1, 0.25);
						vspeed = random_range(-0.4, -0.8);
						scr_darksize();
						image_alpha = 0;
						scr_lerpvar("image_alpha", 0, 1, irandom_range(10, 20));
						scr_script_delayed(scr_lerpvar, irandom_range(30, 60), "image_alpha", 1, 0, irandom_range(10, 20));
						scr_doom(self, 80);
					}
				}

				sprite_index = spr_fcastle_pinkdoor_open;
			}
		}
	});
	c_wait(40);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E2* I wonder who could be in here?/", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_203_0");
	c_facenext("susie", "7");
	c_msgnextloc("\\E7* Got to be someone new.../", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_205_0");
	c_facenext("ralsei", "H");
	c_msgnextloc("\\EH* Let's go^1, Kris!/%", "obj_dw_fcastle_top_pinkdoor_slash_Step_0_gml_207_0");
	c_talk_wait();
	c_panobj(kr_actor, 20);
	c_wait(20);
	c_sel(kr);
	c_facing("d");
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 6 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	cutscenecon = 0;
	global.flag[PINK_FLAG] = 1;

	with (doorinteract)
		instance_destroy();

	with (obj_solidblocksized_alt)
		instance_destroy();
}

with (obj_plat_asset) {
	if (sprite_index == spr_fcastle_pinkdoor || sprite_index == spr_fcastle_pinkdoor_open) {
		image_index = lerp(0, 2.9, array_get(scr_platswap_yscale(), 0));
		image_blend = merge_color(c_white, c_gray, array_get(scr_platswap_yscale(), 0));

		if (variable_instance_exists(id, "floortex") && instance_exists(floortex))
			depth = floortex.depth - 1;
	}
}
