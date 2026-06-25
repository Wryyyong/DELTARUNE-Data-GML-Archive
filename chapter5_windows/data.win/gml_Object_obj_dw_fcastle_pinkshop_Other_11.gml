if (con == 0) {
	if (scr_trigcheck("cut1")) {
		global.interact = 1;
		con = 1;
	}
}

if (con == 1) {
	con = 2;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var su1 = su_actor;
	var ra1 = ra_actor;
	var cam1 = findspriteinfo(spr_debug_cameraregionpreview, "CUT_1", undefined, undefined);
	var blueloc = findsprite(spr_blue_walk_back, "CUT_1", undefined, undefined);
	var kr2 = findspriteinfo(spr_krisu_dark, "CUT_1", undefined, undefined);
	var su2 = findspriteinfo(spr_susie_walk_up_dw, "CUT_1", undefined, undefined);
	var ra2 = findspriteinfo(spr_ralsei_walk_up, "CUT_1", undefined, undefined);
	a_blue = scr_marker_fromasset(blueloc, undefined, 1);

	with (a_blue) {
		image_alpha = 0;
		image_index = 0;
		image_speed = 0;
	}

	var suwait = scr_returnwait_instance(su1, su2, 4);
	var rawait = scr_returnwait_instance(ra1, ra2, 4);
	var krwait = scr_returnwait_instance(kr1, kr2, 4);
	var dawait = max(krwait, suwait, rawait);

	with (su_actor) {
		usprite = spr_susie_walk_up_dw;
		rsprite = spr_susie_walk_right_dw_unhappy;
		dsprite = spr_susie_walk_down_dw_unhappy;
		lsprite = spr_susie_walk_left_dw_unhappy;
	}

	with (ra_actor) {
		usprite = spr_ralsei_walk_up;
		rsprite = spr_ralsei_walk_right_unhappy;
		dsprite = spr_ralsei_walk_down_unhappy;
		lsprite = spr_ralsei_walk_left_unhappy;
	}

	c_sel(ra);
	c_walkto(ra2, dawait, "u");
	c_sel(su);
	c_walkto(su2, dawait, "u");
	c_sel(kr);
	c_walkto(kr2, dawait, "u");
	c_pannable(1);
	c_pan_fancy(cam1.x, cam1.y, krwait);
	c_wait(dawait);
	c_customfunc(function() {
		with (a_blue)
			scr_lerpvar("image_alpha", 0, 1, 15, 1, "in");
	});
	c_wait(15);
	c_wait(15);
	scr_miniface_init_flowers();
	c_msgside("bottom");
	c_speaker("blue");
	c_msgsetsubloc(0, "~1* Welcome to our hidden place./", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_79_0");
	c_msgnextsubloc("~1* A dark road lies ahead of~2you.../", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_80_0");
	c_msgnextsubloc("~1* But^1, if we can^1, we will~2light your way./", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_81_0");
	c_msgnextsubloc("~1* Weapons and armor^1, made from~2our petals^1, linked by your~2coins./", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_82_0");
	c_msgnextsubloc("~1* Even if you may use it~2to defeat us.../", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_83_0");
	c_msgnextsubloc("~1* We know you should have~2this power./", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_84_0");
	c_msgnextsubloc("~1* Now^1, choose 3 of us!/%", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Other_11_gml_85_0");
	c_msgfunc(function() {
		with (a_blue) {
			scr_lerpvar("image_alpha", 1, 0, 30, 1, "in");
			scr_doom(id, 30);
		}
	});
	c_talk();
	c_wait(30);
	c_wait_talk();
	var su3 = {
		x: kr2.x - 6,
		y: kr2.y + 32
	};
	var ra3 = {
		x: kr2.x - 2,
		y: kr2.y + 84
	};
	var suwait2 = scr_returnwait_instance(su2, su3, 4);
	var rawait2 = scr_returnwait_instance(ra2, ra3, 4);
	c_sel(su);
	c_walkto(su3, suwait2, "u");
	c_sel(ra);
	c_walkto(ra3, rawait2, "u");
	var dawait2 = max(suwait2, rawait2);
	c_panobj_fancy(kr_actor, dawait2);
	c_wait(dawait2);
	c_wait(1);
	c_pannable(0);
	c_actortoparty();
	c_terminatekillactors();
}

if (con == 2 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	global.flag[1846] = 4;
	con = 20;
}
