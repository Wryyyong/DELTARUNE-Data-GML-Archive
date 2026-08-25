with (npc_book) {
	if (myinteract == 0) {
		if (scr_keyitemcheck(26)) {
			with (shine)
				instance_destroy();

			with (marker)
				instance_destroy();

			instance_destroy();
		}
	}

	if (myinteract == 3) {
		if (!scr_keyitemcheck(26)) {
			with (shine)
				instance_destroy();

			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (It's a purple book.)/", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_23_0");
			msgnextloc("* (PerpBook was added to your EVIDENCE.)/%", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_24_0");
			d_make();
			myinteract = 999;
		}
	}

	if (myinteract == 999 && !d_ex()) {
		scr_keyitemget(26);
		snd_play(snd_item);
		myinteract = 0;
		global.interact = 0;

		with (marker)
			instance_destroy();

		instance_destroy();
	}
}

with (npc_papers) {
	if (myinteract == 0) {
		if (scr_keyitemcheck(28)) {
			with (shine)
				instance_destroy();

			with (marker)
				instance_destroy();

			instance_destroy();
		}
	}

	if (myinteract == 3) {
		if (!scr_keyitemcheck(28)) {
			with (shine)
				instance_destroy();

			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (It's a papers.)/", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_60_0");
			msgnextloc("* (TrainPlans was added to your EVIDENCE.)/%", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_61_0");
			d_make();
			myinteract = 999;
		}
	}

	if (myinteract == 999 && !d_ex()) {
		scr_keyitemget(28);
		snd_play(snd_item);
		myinteract = 0;
		global.interact = 0;

		with (marker)
			instance_destroy();

		instance_destroy();
	}
}

with (npc_seth) {
	if (myinteract == 3) {
		global.interact = 1;
		myinteract = 99;
		other.aqua_seth_scene_con = 1;
	}
}

with (npc_aqua) {
	if (myinteract == 3) {
		global.interact = 1;
		myinteract = 99;
		other.aqua_seth_scene_con = 1;
	}
}

if (aqua_seth_scene_con == 1) {
	scr_miniface_init_flowers();
	aqua_seth_scene_con = 2;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var ra1 = ra_actor;
	var su1 = su_actor;
	var su2 = findspriteinfo(spr_susie_walk_up_dw, "aquacut", undefined, undefined);
	var ra2 = findspriteinfo(spr_ralsei_walk_up, "aquacut", undefined, undefined);
	var kr2 = findspriteinfo(spr_krisu_dark, "aquacut", undefined, undefined);
	npc_seth.markerstick = false;
	npc_aqua.markerstick = false;
	seth = npc_seth.marker;
	aqua = npc_aqua.marker;

	with (npc_seth) {
		with (mysolid)
			instance_destroy();

		instance_destroy();
	}

	with (npc_aqua) {
		with (mysolid)
			instance_destroy();

		instance_destroy();
	}

	c_pannable();
	c_sel(kr);
	var krwait = c_walkto_straight(kr1, kr2, 4, 0, "u");
	c_sel(su);
	var suwait = c_walkto_straight(su1, su2, 4, 0, "u");
	c_sel(ra);
	var rawait = c_walkto_straight(ra1, ra2, 4, 0, "u");
	var wait1 = max(krwait, suwait, rawait);
	var cam2 = findspriteinfo(spr_debug_cameraregionpreview, "aquacut", #FF9999, undefined);
	c_pan_fancy(cam2.x, cam2.y, wait1);
	c_wait(wait1);
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* The hell are YOU guys doing here!?/", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_138_0");
	c_facenext("seth", 0);
	c_msgnextsubloc("~1* What do you mean US!?/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_140_0");
	c_msgsprite(seth, 2175, 0, 0);
	c_msgfunc(function() {
		with (seth)
			scr_shakeobj();

		snd_play(snd_wing);
	});
	c_msgnextsubloc("~1* We're renovating the~2punishment rooms.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_143_0");
	c_msgnextsubloc("~1* So they have an ACTUAL USE~2FOR ASGORE!?/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_144_0");
	c_msgsprite(seth, 1638);
	c_msgnextsubloc("~1* Why the book are YOU here!?~2Who let YOU past!?/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_146_0");
	c_msgsprite(seth, 6508);
	c_msgfunc(function() {
		snd_play(snd_wing);

		with (seth)
			scr_shakeobj();
	});
	c_facenext("susie", "h");
	c_msgnextloc("\\Eh* Dude^1, Yellow's going to blow himself up!!/", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_153_0");
	c_msgsprite(su, 315);
	c_msgfunc(function() {
		snd_play(snd_wing);
	});
	c_facenext("aqua", 0);
	c_msgnextsubloc("~1* Uuu^1, really!?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_159_0");
	c_msgsprite(aqua, 7948);
	c_msgsprite(su, 592);
	c_msgsprite(seth, 2001, 0, 0);
	c_talk_wait();
	c_wait(15);
	c_customfunc(function() {
		with (aqua)
			visible = false;

		with (scr_marker_fancy(aqua.x, aqua.y, 6118)) {
			with (obj_castlereflect_manager)
				add_reflection(other.id);

			jumpsnd = 424;
			snd_play(jumpsnd, 0.7, 1.2);
			hspeed = -3;
			gravity = 1.5;
			vspeed = -14;
			scr_darksize(id);
			image_speed = 0.1;
			jumpcount = 0;

			step_func = function() {
				reflect_jump_y = (ystart - y) * 2;
				image_speed = lerp(image_speed, 0.5, 0.125);
				hspeed -= 0.2;

				if (y >= ystart && vspeed > 0) {
					jumpcount++;
					snd_play(jumpsnd, 0.7 - (jumpcount / 9), 1.2);
					vspeed = -14;
				}

				if (x < (camerax() - 120))
					instance_destroy();
			};
		}
	});
	c_delay_customfunc(5, function() {
		if (scr_getmsgno_d() == 0) {
			with (obj_actor)
				sprite_index = lsprite;
		}
	});
	c_speaker("aqua");
	c_msgsetsubloc(0, "~1* Yellow!^1! Don't start~2without me!!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_208_0");
	c_msgsprite(seth, 3545);
	c_facenext("seth", 0);
	c_msgnextsubloc("~1* Sigh.../%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_211_0");
	c_msgfunc(function() {
		with (obj_actor)
			sprite_index = usprite;

		with (seth) {
			sprite_index = spr_seth_walk_left;
			image_speed = 0.25;
			scr_lerpvar("hspeed", -6, -10, 15, 1, "in");
		}
	});
	c_talk();
	c_wait_if(seth, "x", "<", cam2.x + 240);
	c_customfunc(function() {
		with (obj_actor)
			sprite_index = lsprite;
	});
	c_wait_talk();
	c_wait_if(seth, "x", "<", cam2.x - 80);
	c_customfunc(function() {
		with (seth)
			instance_destroy();
	});
	c_panobj_fancy(kr_actor, 15);
	var su3 = {
		x: kr2.x + 42,
		y: kr2.y - 16
	};
	var ra3 = {
		x: kr2.x + 94,
		y: kr2.y - 12
	};
	c_sel(su);
	c_walkto(su3, 14, "l");
	c_sel(ra);
	c_walkto(ra3, 14, "l");
	c_wait(15);
	c_sel(kr);
	c_facing("d");
	c_wait(1);
	c_pannable(0);
	c_customfunc(function() {
		global.facing = 0;
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (aqua_seth_scene_con == 2 && !instance_exists(obj_cutscene_master)) {
	scr_flag_set_ext(_ROOM_STATE_FLAG, _aquaandsethbit, 1);
	make_notevidencepapers();
	global.interact = 0;
	aqua_seth_scene_con = 3;
}

with (npc_notevidencepapers) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a series of papers detailing how to turn guilty self-punishment...)/", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_268_0");
		msgnextloc("* (..^1. into amusement park rides.)/%", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_269_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (npc_tracks) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a deadly train track^1. Or a rollercoaster track.)/", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_288_0");
		msgnextloc("* (Depending on optimism level.)/%", "obj_dw_fcastle_dangerous_platforming_slash_Other_19_gml_289_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}
