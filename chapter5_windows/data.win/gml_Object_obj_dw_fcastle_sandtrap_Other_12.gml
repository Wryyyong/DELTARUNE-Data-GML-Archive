if (con == 10.1) {
	scr_miniface_init_flowers();
	var lay = "CUT1";
	con = 10.2;

	with (fadein) {
		var fadetime = 30;
		scr_lerpvar("image_alpha", 1, 0, fadetime, 2, "in");
		scr_doom(id, fadetime + 1);
	}

	scr_cutscene_make();
	scr_maincharacters_actors();
	var ye1 = findspriteinfo(spr_yellow_walk_down, lay);
	actor_count++;
	ye = array_length(global.cinstance) + 1;
	ye_actor = instance_create(ye1.x, ye1.y, obj_actor);
	scr_actor_setup(ye, ye_actor, "yellow");

	with (ye_actor)
		scr_set_facing_sprites("yellow");

	ye_actor.sprite_index = ye_actor.dsprite;
	var kr1 = findspriteinfo(spr_krisu_dark, lay, #87FF72);
	var ra1 = {
		x: kr1.x - 2,
		y: kr1.y + 84
	};
	var su1 = {
		x: kr1.x - 6,
		y: kr1.y + 32
	};
	var kr2 = findspriteinfo(spr_krisu_dark, lay, #6DDDFF);
	var ra2 = findspriteinfo(spr_ralsei_walk_up, lay, #6DDDFF);
	var su2 = findspriteinfo(spr_susie_walk_up_dw, lay, #6DDDFF);
	var ra3 = {
		x: kr2.x - 98,
		y: kr2.y - 12
	};
	var su3 = {
		x: kr2.x - 54,
		y: kr2.y - 16
	};
	var walkspd = 4;
	c_pannable(1);
	var _cam = findspriteinfo(spr_debug_cameraregionpreview, lay);
	camera_setxy(_cam.x, _cam.y);
	c_sel(ye);
	c_facing("u");
	c_sel(kr);
	c_setxy(kr1.x, kr1.y);
	c_facing("u");
	c_sel(ra);
	c_setxy(ra1.x, ra1.y);
	c_facing("u");
	c_sel(su);
	c_setxy(su1.x, su1.y);
	c_facing("u");
	c_sel(kr);
	var krwait = c_walkto_straight(kr1, kr2, walkspd, 0, "u");
	c_sel(ra);
	var rawait = c_walkto_straight(ra1, ra2, walkspd, 0, "u");
	c_sel(su);
	var suwait = c_walkto_straight(su1, su2, walkspd, 0, "u");
	c_wait(max(krwait, suwait, rawait));
	c_wait(15);
	c_sel(ye);
	c_autowalk(0);
	c_sprite_set(ye, 1170, 0);
	c_customfunc(function() {
		with (ye_actor)
			anim = scr_lerpvar("image_index", 0, 2, 20);
	});
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Oh^1, howdy^1, y'all!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_68_0");
	c_msgnextsubloc("~1* Just gonna find a good place~2to bury myself alive.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_69_0");
	c_msgfunc(function() {
		with (ye_actor) {
			if (variable_instance_exists(id, "anim")) {
				with (anim)
					instance_destroy();
			}
		}
	});
	c_msgsprite(ye, 8445, 0, 0.16666666666666666);
	c_msgnextsubloc("~1* Have a great'un!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_76_0");
	c_msgsprite(ye, 986, 0, 0.25);
	c_talk();
	c_wait_talk();
	c_sel(ye);
	c_autowalk(1);
	c_autofacing(1);
	c_walk(1, 6, 999);
	c_customfunc(function() {
		mus_fade(global.currentsong[1], 30);

		with (obj_astream) {
			if (string_pos("cowboy", songname))
				scr_doom(id, 31);
		}
	});
	c_wait(15);
	c_sel(ra);
	c_autofacing(1);
	c_facing("ralseiunhappy");
	c_sprite(spr_ralsei_gonk);
	c_sel(su);
	c_autofacing(1);
	c_facing("susieunhappy");
	c_sprite(susie_right_gonk_dw);
	c_customfunc(function() {
		tempface = scr_marker_fancy(0, 0, 269);

		with (tempface) {
			image_index = 21;
			image_speed = 0;
			mem = {
				x: x,
				y: y
			};
			con = 0;
			dodraw = false;

			step_func = function() {
				if (con == 0) {
					if (instance_exists(obj_face)) {
						con = 1;
						dodraw = 1;
						x = obj_face.x;
						y = obj_face.y;

						with (obj_face)
							x = -room_width;
					}
				}

				if (con == 1 && !instance_exists(obj_face)) {
					dodraw = false;
					instance_destroy();
				}
			};

			draw_func = function() {
				if (dodraw) {
					draw_sprite_ext(spr_face_susie_gonk, 0, x - 27, y - 4, 2, 2, 0, c_white, 1);
					draw_sprite_ext(spr_face_ralsei_gonk, 0, x + 200 + 201, y - 8, 2, 2, 0, c_white, 1);
				}
			};
		}

		global.typer = 79;
		global.fc = 1;
		msgsetloc(0, "\\EC* .../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_133_0");
	});
	c_talk();
	c_wait_talk();
	c_sel(ra);
	rawait = c_walkto_straight(ra2, ra3, 6, 0, "r");
	c_sel(su);
	suwait = c_walkto_straight(su2, su3, 6, 0, "r");
	c_wait(max(suwait, rawait));
	c_customfunc(function() {
		global.currentsong[0] = snd_init("flower_castle.ogg");
		global.currentsong[1] = snd_loop(global.currentsong[0]);
		audio_sound_set_track_position(global.currentsong[1], 7);
		snd_volume(global.currentsong[1], 0, 0);
		snd_volume(global.currentsong[1], 1, 30);
	});
	_cam = scr_getcam();
	c_wait_if(ye_actor, "x", ">=", _cam.x + 640);
	c_pannable(0);
	c_actortoparty();
	c_terminatekillactors();
}

if (con == 10.2 && !instance_exists(obj_cutscene_master)) {
	con = 15;
	global.facing = 0;
	global.flag[leftplot] = plotphase1;
	global.interact = 0;
}

if (con == 15) {
	var trig = false;

	with (cut2trig) {
		if (place_meeting(x, y, obj_mainchara))
			trig = true;
	}

	if (trig == true) {
		con = 15.1;
		global.interact = 1;
	}
}

if (con == 15.1) {
	con = 15.2;
	var lay = "CUT2";
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = 1200;
	var su1 = su_actor;
	var ra1 = ra_actor;
	var kr2 = findspriteinfo(spr_krisr_dark, lay);
	var ra2 = findspriteinfo(spr_ralsei_walk_right, lay);
	var su2 = findspriteinfo(spr_susie_walk_right_dw, lay);
	var su3 = {
		x: kr2.x + 42,
		y: kr1.y - 16
	};
	var ra3 = {
		x: kr2.x + 94,
		y: kr2.y - 12
	};
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 30);
	});
	c_msgruncheck(true);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EL* Susie^1, look!/%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_204_0");
	c_talk_wait();
	var cam = findspriteinfo(spr_debug_cameraregionpreview, lay);
	c_sel(kr);
	var krwait = c_walkto_straight(kr1, {
		x: kr2.x,
		y: kr1.y
	}, 4, 0, "r");
	var suwait = scr_returnwait_instance(su1, su2, 8);
	var rawait = scr_returnwait_instance(su1, su2, 8);
	var dawait = max(suwait, rawait);
	c_sel(su);
	c_facing("susieunhappy");
	c_autofacing(0);
	c_sprite(spr_susie_walk_right_worried_dw);
	c_walkto(su2, dawait);
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_autofacing(0);
	c_sprite(spr_ralsei_walk_right_worried);
	c_walkto(ra2, dawait);
	c_pannable(1);
	c_pan_fancy(cam.x, cam.y, dawait);
	c_customfunc(function(arg0) {
		var snd = snd_init("meeting_flower_cowboy.ogg");
		sadcowboy = snd_loop(snd);
		snd_pitch(sadcowboy, 0.6);
		snd_volume(sadcowboy, 0, 0);
		snd_volume(sadcowboy, 1, arg0[0]);
	}, [dawait]);
	c_wait(dawait);
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EM* .../", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_237_0");
	c_facenext("susie", "G");
	c_msgnextloc("\\EG* .../", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_239_0");
	c_facenext("ralsei", "Z");
	c_msgnextloc("\\EZ* Maybe he's just.../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_241_0");
	c_talk_wait();
	var sufr = findspriteinfo(spr_susie_walk_right_dw, "CUT2", undefined, undefined);
	suwait = scr_returnwait_instance(sufr, su3, 6);
	c_sel(su);
	c_autofacing(1);
	c_walkto(su3, suwait, "l");
	c_delay_customfunc(round(suwait / 3), function() {
		with (obj_actor) {
			if (name == "ralsei")
				sprite_index = spr_ralsei_walk_left_worried;
		}
	});
	c_panobj_fancy(kr_actor, suwait + 8, {
		easetype: "easeinoutcubic"
	});
	c_wait(suwait + 8);
	c_customfunc(function() {
		snd_volume(sadcowboy, 0, 30);

		with (obj_astream) {
			if (string_pos("cowboy", songname))
				scr_doom(id, 31);
		}
	});
	c_speaker("susie");
	c_msgsetloc(0, "\\EH* Kris^1. We gotta unbury that guy^1. Now./%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_261_0");
	c_talk();
	c_wait_talk();
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 1, 30);
	});
	var rafro = findspriteinfo(spr_ralsei_walk_right, "CUT2", undefined, undefined);
	var raend = {
		x: kr2.x + 94,
		y: kr_actor.y - 12
	};
	rawait = scr_returnwait_instance(rafro, raend, 8);
	c_sel(ra);
	c_autofacing(1);
	c_walkto(raend, rawait, "l");
	c_wait(rawait + 1);
	c_pannable(0);
	c_actortoparty();
	c_terminatekillactors();
}

if (con == 15.2 && !instance_exists(obj_cutscene_master)) {
	with (sign1)
		talked = 0;

	con = 20;
	global.facing = 0;
	global.flag[leftplot] = plotphase2;
	global.interact = 0;
}

if (con == 15 || con == 20) {
	var trig = false;

	with (cut3trig) {
		if (place_meeting(x, y, obj_mainchara))
			trig = true;
	}

	if (trig == true) {
		con = 20.1;
		global.interact = 1;
	}
}

if (con == 20.1) {
	scr_miniface_init_flowers();
	con = 20.2;
	var lay = "CUT3";
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var su1 = su_actor;
	var ra1 = ra_actor;

	with (su_actor)
		scr_set_facing_sprites("susieunhappy");

	with (ra_actor)
		scr_set_facing_sprites("ralseiunhappy");

	lay = "CUT3";
	var ye1 = findspriteinfo(spr_yellow_walk_right, lay, undefined, undefined);
	var ye2 = findspriteinfo(spr_yellow_walk_down, lay, undefined, undefined);
	var ye4 = findspriteinfo(spr_yellow_walk_down, lay, #FFFF6B, undefined);
	var ye3 = ye4;
	yedigloc = ye3;
	var cam1 = findspriteinfo(spr_debug_cameraregionpreview, lay, c_yellow, undefined);
	var kr2 = findspriteinfo(spr_krisd_dark, lay, #4775FF, undefined);
	var su2 = findspriteinfo(spr_susie_walk_down_dw, lay, #4775FF, undefined);
	var ra2 = findspriteinfo(spr_ralsei_walk_down, lay, #4775FF, undefined);
	var krhat = findspriteinfo(spr_krisd_dark, lay, #FFFF82, undefined);
	var kr3 = findspriteinfo(spr_krisu_dark, lay, undefined, undefined);
	var ra3 = findspriteinfo(spr_ralsei_walk_left, lay, #FFFF42, undefined);
	var su3 = findspriteinfo(spr_susie_walk_right_dw, lay, #FFFF42, undefined);
	sudigloc = su3;
	radigloc = ra3;
	var holeshape = findspriteinfo(spr_yellow_holeshape, lay, #936F67, undefined);
	actor_count++;
	ye = array_length(global.cinstance) + 1;
	ye_actor = instance_create(ye1.x, ye1.y, obj_actor);
	scr_actor_setup(ye, ye_actor, "yellow");

	with (ye_actor) {
		scr_set_facing_sprites("yellow");
		sprite_index = rsprite;
		visible = false;
	}

	var suwait = scr_returnwait_instance(su1, su2, 6);
	var rawait = scr_returnwait_instance(ra1, ra2, 6);
	var krwait = scr_returnwait_instance(kr1, kr2, 4);
	c_sel(ra);
	c_walkto(ra2, rawait);
	c_sel(su);
	c_walkto(su2, suwait);
	c_sel(kr);
	c_walkto(kr2, krwait, "d");
	c_sel(ra);
	c_autofacing(0);
	c_sprite(spr_ralsei_walk_down_shock);
	c_sel(su);
	c_autofacing(0);
	c_sprite(spr_susie_walk_down_dw_shock);
	var dawait = max(suwait, rawait, krwait);
	c_pannable(1);
	c_pan_fancy(cam1.x, cam1.y, dawait - 1);
	c_wait(dawait);
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 30);
	});
	c_speaker("susie");
	c_msgsetloc(0, "\\EZ* Quick^1! Kris^1, the hat!!/%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_396_0");
	c_talk_wait();
	c_sel(kr);
	krwait = scr_returnwait_instance(kr2, krhat, 4);
	c_walkto(krhat, krwait, "d");
	c_wait(krwait);
	c_snd_play(snd_item);
	c_var_instance(id, "attachhat", true);
	c_wait(15);
	c_sel(su);
	c_sprite(spr_susie_walk_down_dw);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_down);
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Heheh^1, nice./%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_409_0");
	c_talk_wait();
	c_wait(15);
	c_sel(su);
	c_sprite(spr_susie_blink_dw);
	c_autowalk(false);
	c_wait(4);
	c_imageindex(1);
	c_snd_play(snd_xylophone_blink);
	c_wait(4);
	c_imageindex(0);
	c_wait(4);
	c_imageindex(1);
	c_snd_play(snd_xylophone_blink);
	c_wait(4);
	c_imageindex(0);
	c_wait(4);
	c_imageindex(1);
	c_snd_play(snd_xylophone_blink);
	c_wait(4);
	c_imageindex(0);
	c_wait(15);
	c_snd_play(snd_wing);
	c_sel(su);
	c_sprite(spr_susie_sheeh);
	c_shakeobj();
	c_sel(ra);
	c_sprite(spr_ralsei_down_surprised2);
	c_shakeobj();
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\E5* Damnit^1, wait^1! Yellow^1! He must be under there!/", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_428_0");
	c_msgnextloc("\\EH* Ralsei^1, start digging!!/%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_429_0");
	c_msgfunc(function() {
		with (su_actor)
			sprite_index = spr_susie_walk_right_dw_unhappy;

		with (ra_actor)
			sprite_index = spr_ralsei_walk_left_unhappy;
	});
	c_talk_wait();
	c_sel(ra);
	c_autofacing(1);
	c_autowalk(1);
	c_sel(su);
	c_autofacing(1);
	c_autowalk(1);
	suwait = scr_returnwait_instance(su2, su3, 6);
	rawait = scr_returnwait_instance(ra2, ra3, 6);
	var runwait = max(suwait, rawait);
	c_sel(kr);
	c_walkto(kr3, runwait, "u");
	c_sel(su);
	c_walkto(su3, runwait, "u");
	c_sel(ra);
	c_walkto(ra3, runwait, "u");
	c_wait(15);
	c_sel(ra);
	c_autowalk(0);
	c_sel(su);
	c_autowalk(0);
	c_sprite_set(ra, 625, undefined, 0.25);
	c_sprite_set(su, 3180, undefined, 0.25);
	c_var_instance(id, "sudig", true);
	c_var_instance(id, "radig", true);
	c_wait(45);
	c_sel(ye);
	c_visible(true);
	var yewait = c_walkto_straight(ye1, ye2, 6, 1);
	c_customfunc(function(arg0) {
		var snd = snd_init("meeting_flower_cowboy.ogg");
		cowboy = snd_loop(snd);
		snd_volume(cowboy, 0, 0);
		snd_volume(cowboy, 1, arg0[0]);
	}, [yewait]);
	c_wait(yewait);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Howdy^1, fellas!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_468_0");
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* Don't just stand there^1, idiot^1! Help us!/", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_470_0");
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Y-Yes'm!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_472_0");
	c_msgfunc(function() {
		with (ye_actor) {
			sprite_index = spr_yellow_dumbfounded;
			scr_shakeobj();
			snd_play(snd_wing);
		}
	});
	c_talk_wait();
	var yewalk = scr_returnwait_instance(ye2, ye3, 6);
	c_sel(ye);
	c_walkto(ye3, yewalk);
	c_wait(yewalk);
	c_sel(ye);
	c_autowalk(0);
	c_sprite_set(ye, 3799, undefined, 0.25);
	c_var_instance(id, "yedig", true);
	c_wait(90);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* What're we'all doin'?/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_492_0");
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* Trying to dig you out of the.../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_494_0");
	c_talk();
	c_wait_box_end(2);
	c_customfunc(function() {
		snd_volume(cowboy, 0, 5);
	});
	c_var_instance(id, "sudig", false);
	c_var_instance(id, "radig", false);
	c_var_instance(id, "yedig", false);
	c_sel(ra);
	c_imagespeed(0);
	c_sel(ye);
	c_imagespeed(0);
	c_sprite_set(su, 6552, 0, 0);
	c_wait_talk();
	c_wait(4);
	c_sprite_set(su, 7553, 0, 0);
	c_wait(15);
	c_snd_play(snd_xylophone_blink);
	c_sprite_set(su, 7553, 1, 0);
	c_wait(6);
	c_sprite_set(su, 7553, 0, 0);
	c_wait(6);
	c_snd_play(snd_xylophone_blink);
	c_sprite_set(su, 7553, 1, 0);
	c_wait(6);
	c_sprite_set(su, 7553, 0, 0);
	c_wait(30);
	c_snd_play(snd_wing);
	c_sel(su);
	c_facing("u");
	c_autowalk(1);
	c_sel(ra);
	c_facing("u");
	c_autowalk(1);
	c_sel(ye);
	c_facing("d");
	c_autowalk(1);
	c_customfunc(function() {
		snd_volume(cowboy, 1, 60);
	});
	c_speaker("susie");
	c_msgsetloc(0, "\\EB* Wait a sec./%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_534_0");
	c_talkwait();
	c_wait(8);
	c_sel(su);
	c_sprite(spr_susie_walk_back_arm);
	c_sel(ye);
	c_copy(ye4);
	c_wait(12);
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Hey^1, man^1. Thought you were buried alive or something./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_543_0");
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Oh^1, no sirree^1! I just left my~2spare hat here.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_545_0");
	c_msgfunc(function() {
		with (ye_actor) {
			sprite_index = spr_yellow_doffcap;
			image_index = 0;

			if (variable_instance_exists(id, "imggo")) {
				with (imggo)
					instance_destroy();
			}

			imggo = scr_lerpvar("image_index", 0, 2, 20);
		}
	});
	c_msgnextsubloc("~1* As'n a marker^1, for where I'll~2be buried later./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_555_0");
	c_msgfunc(function() {
		with (ye_actor) {
			if (variable_instance_exists(id, "imggo")) {
				with (imggo)
					instance_destroy();
			}

			sprite_index = spr_yellow_hat_down;
		}
	});
	c_talk_wait();
	lay = "CUT3_2";
	ye1 = findspriteinfo(spr_yellow_walk_down, lay, #FFFF6B, undefined);
	kr1 = findspriteinfo(spr_krisu_dark, lay, undefined, undefined);
	ra1 = findspriteinfo(spr_ralsei_walk_left, "CUT3", #F899FF, undefined);
	su1 = findspriteinfo(spr_susie_walk_right_dw, "CUT3", #F899FF, undefined);
	c_sel(kr);
	c_autofacing(0);
	c_walkto(kr1, 15, "u");
	c_sel(ra);
	c_facing("l");
	c_autowalk(1);
	c_autofacing(0);
	c_walkto(ra1, 15, "l");
	c_sel(su);
	c_facing("r");
	c_autowalk(1);
	c_autofacing(0);
	c_walkto(su1, 15, "r");
	c_sel(ye);
	c_facing("d");
	c_autowalk(1);
	c_autofacing(0);
	c_walkto(ye1, 15, "d");
	c_customfunc(function() {
		targpitch = 0.6;

		with (yellowhole)
			scr_lerpvar("image_alpha", image_alpha, 1, 15, 2, "in");
	});
	c_wait(15);
	c_wait(15);
	c_sprite_set(ye, 5515, 0, 0);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Nice^1! Y'all dug a perfect~2hole jus' for lil' old me./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_585_0");
	c_talk_wait();
	su2 = findspriteinfo(spr_susie_walk_up_dw, lay, #873DFF, undefined);
	ye2 = findspriteinfo(spr_yellow_walk_down, lay, #FFFF6B, undefined);
	suwait = scr_returnwait_instance(su1, su2, 10);
	c_sel(su);
	c_autowalk(1);
	c_autofacing(1);
	c_walkto(su2, suwait, "u");
	c_sel(ye);
	c_facing("d");
	c_autofacing(0);
	c_autowalk(1);
	c_wait(suwait + 1);
	c_sel(su);
	c_autowalk(0);
	c_sprite_set(su, 746, 0, 0.25);
	c_sel(ra);
	c_facing("u");
	c_customfunc(function() {
		targpitch = 1;
	});
	c_speaker("susie");
	c_msgsetloc(0, "\\EK* Uhh^1, actually^1. You don't need^1. This./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_601_0");
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Huh^1? Whyzat?/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_603_0");
	c_msgsprite(ye, 2800);
	c_msgsprite(su, su_actor.usprite, 0, 0);
	c_facenext("susie", "D");
	c_msgnextloc("\\ED* ..^1. look./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_608_0");
	c_msgsprite(ye, ye_actor.dsprite);
	c_msgsprite(su, 8187);
	c_msgnextloc("\\ES* We just..^1. wanted the key^1, okay?/", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_612_0");
	c_msgsprite(su, 5683);
	c_msgnextloc("\\ET* You're a nice guy^1. We didn't want you to bury yourself./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_615_0");
	c_msgsprite(su, su_actor.usprite);
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Oh^1, my tin stars..^1. y'all are~2just too kind./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_619_0");
	c_msgsprite(ye_actor, 5515, 0, 0);
	c_msgnextsubloc("~1* No buryin'. I'll take it to~2my little cowboy heart./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_621_0");
	c_msgsprite(ye_actor, 5515, 1, 0);
	c_msgnextsubloc("~1* Now^1, I gotta go to the next~2room now./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_623_0");
	c_msgsprite(ye_actor, ye_actor.dsprite, 0, 0);
	c_talk_wait();
	ye3 = findspriteinfo(spr_yellow_walk_up, lay, #FF21B8, undefined);
	var cam2 = findspriteinfo(spr_debug_cameraregionpreview, lay, #A189FF, undefined);
	c_sel(ye);
	c_autowalk(1);
	c_autofacing(1);
	yewait = scr_returnwait_instance(ye2, ye3, 6);
	c_walkto(ye3, yewait, "u");
	c_delay_customfunc(round((yewait * 3) / 4), function() {
		targpitch = 0.6;
	});
	c_pan_fancy(cam2.x, cam2.y, yewait);
	c_wait(yewait);
	c_wait(5);
	c_customfunc(function() {
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		scr_shakescreen();
		snd_play(snd_locker);
	});
	c_wait(5);
	c_wait(15);
	c_sel(ye);
	c_autowalk(0);
	c_sprite_set(ye, 986, 0, 0.25);
	c_msgside("bottom");
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Y'all take it easy!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_654_0");
	c_talk_wait();
	c_customfunc(function() {
		snd_volume(cowboy, 0, 30);

		with (obj_astream) {
			if (string_pos("cowboy", songname))
				scr_doom(id, 31);
		}
	});
	c_wait(15);
	c_sel(ye);
	c_autowalk(1);
	c_walk("u", 1, 30);
	c_wait(5);
	c_customfunc(function(arg0) {
		snd_volume(global.currentsong[1], 1, arg0[0]);
	}, [round(yewait / 2)]);
	c_pan_fancy(cam1.x, cam1.y, round(yewait / 2));
	c_wait(round(yewait / 2));
	c_wait(8);
	c_customfunc(function() {
		tempface = scr_marker_fancy(0, 0, 8177);

		with (tempface) {
			cam = scr_getcam();
			image_index = 1;
			image_speed = 0;
			con = 0;
			dodraw = false;

			step_func = function() {
				if (con == 0) {
					if (instance_exists(obj_face)) {
						con = 1;
						dodraw = 1;
						x = obj_face.x + 504;
						y = (obj_face.y - 10) + 2;
					}
				}

				if (con == 1 && !instance_exists(obj_face)) {
					dodraw = false;
					instance_destroy();
				}
			};

			draw_func = function() {
				if (dodraw) {
					draw_sprite_ext(spr_face_r_nohat_worryext, 0, x, y, -2, 2, 0, c_white, 1);
					draw_sprite_ext(spr_face_susie_alt_worryext, 1, cam.x + 69, cam.y + 350, 2, 2, 0, c_white, 1);
				}
			};
		}

		global.typer = 79;
		global.fc = 1;
		msgsetloc(0, "\\EG* .../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_713_0");
	});
	c_talk();
	c_wait_talk();
	c_sel(ra);
	c_autowalk(1);
	c_autofacing(1);
	c_sel(su);
	c_autowalk(1);
	c_autofacing(1);
	var suend = {
		x: kr1.x - 6,
		y: kr1.y - 64
	};
	var raend = {
		x: kr1.x - 2,
		y: kr1.y - 108
	};
	c_sel(ra);
	rawait = c_walkto_straight(ra1, raend, 4, 0, "d");
	c_sel(su);
	suwait = c_walkto_straight(su2, suend, 4, 0, "d");
	dawait = max(rawait, suwait);
	c_panobj_fancy(kr_actor, dawait);
	c_wait(dawait);
	c_wait(1);
	c_sel(kr);
	c_facing("d");
	c_wait(5);
	c_customfunc(function() {
		attachhat = false;

		with (yellowhat) {
			var spr = sprite_index;
			other.yellowhat_flyaway = instance_create(x, y, obj_trigger_interact);

			with (other.yellowhat_flyaway) {
				sprite_index = spr;
				scr_size(2, 2);
				visible = true;
				hspeed = 4;
			}

			instance_destroy();
		}
	});
	c_wait(8);
	c_pannable(0);
	c_actortoparty();
	c_terminatekillactors();
}

if (con == 20.2 && audio_exists(cowboy)) {
	pitch = lerp(pitch, targpitch, 1/15);
	audio_sound_pitch(cowboy, pitch);
}

if (con == 20.2 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	global.facing = 0;
	con = 25;
	global.flag[leftplot] = plotphase2a;
}

var digrate = 16;

if (sudig && (siner % digrate) == 0) {
	snd_play(snd_wing, 0.3, 1.4);

	with (su_actor) {
		if (variable_instance_exists(id, "myshake")) {
			with (myshake)
				instance_destroy();
		}

		var su3 = obj_dw_fcastle_sandtrap.sudigloc;
		setxy(su3.x, su3.y);
		myshake = scr_shakeobj(id, 4, 2);
	}
}

if (radig && ((siner + round(digrate / 2)) % digrate) == 0) {
	snd_play(snd_wing, 0.3, 1.2);

	with (ra_actor) {
		if (variable_instance_exists(id, "myshake")) {
			with (myshake)
				instance_destroy();
		}

		var ra3 = obj_dw_fcastle_sandtrap.radigloc;
		setxy(ra3.x, ra3.y);
		myshake = scr_shakeobj(id, 4, 2);
	}
}

if (yedig) {
	if (radig && ((siner + round(digrate / 3)) % digrate) == 0) {
		snd_play(snd_wing, 0.3, 1);

		with (ye_actor) {
			if (variable_instance_exists(id, "myshake")) {
				with (myshake)
					instance_destroy();
			}

			var ye3 = obj_dw_fcastle_sandtrap.yedigloc;
			setxy(ye3.x, ye3.y);
			myshake = scr_shakeobj(id, 4, 2);
		}
	}
}

if (con == 50) {
	if (!binit) {
		binit = true;
		blue = scr_marker_fromasset(findsprite(spr_blue_walk_l, "CUT_BLUE"));
		blue.sprite_index = spr_blue_crouch;
		bltrigs = [];
		var trigs = findsprite_all(1972, "CUT_BLUE", 16743034);

		for (var i = 0; i < array_length(trigs); i++) {
			array_push(bltrigs, scr_marker_fromasset(trigs[i]));
			bltrigs[i].visible = false;
		}
	} else {
		var trig = false;

		if (global.interact == 0) {
			for (var i = 0; i < array_length(bltrigs); i++) {
				with (bltrigs[i]) {
					if (place_meeting(x, y, obj_mainchara))
						trig = true;
				}
			}
		}

		if (trig) {
			con = 51;
			global.interact = 1;
		}
	}
}

if (con == 51) {
	con = 52;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var su1 = su_actor;
	var ra1 = ra_actor;
	c_sel(ra);
	c_autofacing(1);
	c_facing("ralseiunhappy");
	c_sel(su);
	c_autofacing(1);
	c_facing("susieunhappy");
	var cam1 = scr_getcam();
	var cam2 = findspriteinfo(spr_debug_cameraregionpreview, "cut_blue", #FFB2B2, undefined);
	var kr2 = findspriteinfo(spr_krisd_dark, "CUT_BLUE", undefined, undefined);
	var su2 = findspriteinfo(spr_susie_walk_down_dw, "CUT_BLUE", undefined, undefined);
	var ra2 = findspriteinfo(spr_ralsei_walk_down, "CUT_BLUE", undefined, undefined);
	c_pannable(1);
	c_sel(kr);
	var krwait1 = c_walkto_straight(kr1, kr2, 4, 1, "d");
	c_sel(su);
	var suwait1 = c_walkto_straight(su1, su2, 4, 1, "d");
	c_delay_sprite(suwait1 + 1, su_actor, 1546);
	c_sel(ra);
	var rawait1 = c_walkto_straight(ra1, ra2, 4, 1, "d");
	c_delay_sprite(rawait1 + 1, ra_actor, 496);
	var maxwait1 = max(krwait1, rawait1, suwait1);
	c_pan_fancy(cam2.x, cam2.y, maxwait1);
	c_customfunc(function(arg0) {
		snd_volume(global.currentsong[1], 0, arg0[0]);
	}, [maxwait1]);
	c_wait(maxwait1);
	c_speaker("bluef");
	c_msgsetloc(0, "\\E5* Yellow..^1. Yellow my dear^1, where are you?/", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_898_0");
	c_msgnextloc("\\E5* This scarlet..^1. is this..^1. is he.../", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_899_0");
	c_facenext("susie", "E");
	c_msgnextloc("\\EE* Look^1, we don't know anything about this one./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_901_0");
	c_msgsprite(su, 580, 0, 0);
	c_facenext("bluef", "2");
	c_msgnextloc("\\E2* \"This one.\"/", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_904_0");
	c_msgsprite(blue, 1367);
	c_msgsprite(ra, 4908, 0, 0);
	c_msgsprite(su, 7422, 0, 0);
	c_facenext("susie", "G");
	c_msgnextloc("\\EG* Or othered^1. Ones./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_909_0");
	c_facenext("bluef", "3");
	c_msgnextloc("\\E3* .../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_911_0");
	c_msgsprite(blue, 7787);
	c_talk_wait();
	c_wait(15);
	c_snd_play(snd_wing);
	c_sprite_set(blue, 6588);
	c_speaker("bluef");
	c_msgsetloc(0, "\\E0* Listen^1, you three^1. Integrity..^1. is a virtue./", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_920_0");
	c_msgnextloc("\\Ey* Now^1, is there anything you would like to tell Mr. Butterfly?/%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_921_0");
	c_customfunc(function() {
		with (blue)
			scr_depth(undefined, -500);
	});
	c_msgsprite(blue, 5153, 0, 0.25);
	c_talk_wait();
	c_wait(30);
	c_customfunc(function() {
		tempface = scr_marker_fancy(0, 0, 269);

		with (tempface) {
			image_index = 21;
			image_speed = 0;
			mem = {
				x: x,
				y: y
			};
			con = 0;
			dodraw = false;

			step_func = function() {
				if (con == 0) {
					if (instance_exists(obj_face)) {
						con = 1;
						dodraw = 1;
						x = obj_face.x;
						y = obj_face.y;

						with (obj_face)
							x = -room_width;
					}
				}

				if (con == 1 && !instance_exists(obj_face)) {
					dodraw = false;
					instance_destroy();
				}
			};

			draw_func = function() {
				if (dodraw) {
					var cam = scr_getcam();
					draw_sprite_ext(spr_face_susie_alt_worryext, 0, cam.x + 476, cam.y + 350, 2, 2, 0, c_white, 1);
					draw_sprite_ext(spr_face_r_nohat_worryext, 1, cam.x + 50, cam.y + 342, 2, 2, 0, c_white, 1);
				}
			};
		}

		global.typer = 79;
		global.fc = 1;
		msgsetloc(0, "\\EC* .../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_969_0");
	});
	c_sel(su);
	c_autofacing(1);
	c_facing("r");
	c_sel(ra);
	c_autofacing(1);
	c_facing("l");
	c_msgstay(30);
	c_talk();
	c_wait_talk();
	c_msgstay(0);
	c_speaker("bluef");
	c_msgsetloc(0, "\\Ew* If you don't^1, Mr. Butterfly's going to be very angry.../", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_979_0");
	c_msgsprite(blue, 6093);
	c_facenext("susie", "R");
	c_msgnextloc("\\ER* ..^1. look^1. There was a misunderstanding^1, and.../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_982_0");
	c_msgsprite(su, 710, 0, 0);
	c_talk_wait();
	c_customfunc(function() {
		var aquajump = findspriteinfo(spr_aqua_green_hold, "cut_blue", undefined, undefined);
		aqua = instance_create(aquajump.x, aquajump.y, obj_dw_fcastle_sandtrap_greenaqua);
		aqua.version = 2;
	});
	c_delay_sprite(3, blue, 985, 0, 0);
	c_delay_sprite(3, ra, 7211, 0, 0);
	c_delay_sprite(3, su, 631, 0, 0);
	c_customfunc(function() {
		snd_play_delay(snd_wing, 3, 0.6, 1.1);
		snd_play_delay(snd_wing, 3, 0.4, 1);
	});
	c_delaycmd(3, "shakeobj", ra_actor);
	c_delaycmd(3, "shakeobj", su_actor);
	c_wait(38);
	c_sprite_set(su_actor, 7509);
	c_sprite_set(ra_actor, 6182);
	scr_miniface_init_flowers();
	c_speaker("aqua");
	c_msgsetsubloc(0, "~1* Yellow's in jail and tried to~2blow himself up!!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_1011_0");
	c_talk_wait();
	c_customfunc(function() {
		scr_shakeobj(blue);
	});
	c_sprite_set(blue, 6427);
	c_wait(30);
	c_speaker("bluef");
	c_msgsetloc(0, "\\E2* All of you^1, stay here./%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_1022_0");
	c_msgsprite(blue, 6588);
	c_talk_wait();
	c_customfunc(function() {
		with (obj_dw_fcastle_sandtrap_greenaqua)
			aqua.sprite_index = spr_aqua_wave;
	});
	c_delay_sprite(8, su, 1546);
	c_delay_sprite(8, ra, 496);
	var cam3 = findspriteinfo(spr_debug_cameraregionpreview, "cut_blue", #4977FF, undefined);
	var blue1 = blue;
	var blue2 = findspriteinfo(spr_enemy_blue_ballet, "cut_blue", undefined, undefined);
	var blwait1 = scr_returnwait(blue1.x, blue1.y, blue1.x, blue2.y, 6);
	var blwait2 = scr_returnwait(blue1.x, blue2.y, blue2.x, blue2.y, 6);
	c_customfunc(function() {
		with (obj_dw_fcastle_sandtrap)
			doClouds();
	});
	c_pan_fancy(cam3.x, cam3.y, blwait1);
	c_sprite_set(blue, 1971, 0, -0.25);
	c_lerp_var_instance(blue, "y", blue1.y, blue2.y, blwait1);
	c_wait(blwait1);
	c_lerp_var_instance(blue, "x", blue1.x, blue2.x, blwait2);
	c_wait(blwait2 + 1);
	c_customfunc(function() {
		with (blue)
			instance_destroy();
	});
	c_speaker("aqua");
	c_msgsetsubloc(0, "~1* I helped too!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_1055_0");
	c_talk_wait();
	c_customfunc(function() {
		with (obj_dw_fcastle_sandtrap_greenaqua)
			con = 1;
	});
	c_pan_fancy(cam2.x, cam2.y, 15);
	c_wait(15);
	c_customfunc(function() {
		tempface = scr_marker_fancy(0, 0, 269);

		with (tempface) {
			cam = scr_getcam();
			image_index = 21;
			image_speed = 0;
			mem = {
				x: x,
				y: y
			};
			con = 0;
			dodraw = false;

			step_func = function() {
				if (con == 0) {
					if (instance_exists(obj_face)) {
						con = 1;
						dodraw = 1;
						x = obj_face.x;
						y = obj_face.y;

						with (obj_face)
							x = -room_width;
					}
				}

				if (con == 1 && !instance_exists(obj_face)) {
					dodraw = false;
					instance_destroy();
				}
			};

			draw_func = function() {
				if (dodraw) {
					draw_sprite_ext(spr_face_susie_alt_worryext, 2, cam.x + 476, cam.y + 350, 2, 2, 0, c_white, 1);
					draw_sprite_ext(spr_face_r_nohat_worryext, 2, cam.x + 50, cam.y + 342, 2, 2, 0, c_white, 1);
				}
			};
		}

		global.typer = 79;
		global.fc = 1;
		msgsetloc(0, "\\EC* .../%", "obj_dw_fcastle_sandtrap_slash_Other_12_gml_1103_0");
	});
	c_sel(su);
	c_autofacing(1);
	c_facing("r");
	c_sel(ra);
	c_autofacing(1);
	c_facing("l");
	c_talk();
	c_wait_talk();
	var suend = {
		x: kr2.x - 6,
		y: kr2.y - 64
	};
	var raend = {
		x: kr2.x - 2,
		y: kr2.y - 108
	};
	c_sel(ra);
	var rw = c_walkto_straight(ra2, raend, 6, 0, "d");
	c_sel(su);
	var sw = c_walkto_straight(su2, suend, 6, 0, "d");
	var endwait = max(rw, sw) + 1;
	c_customfunc(function(arg0) {
		snd_volume(global.currentsong[1], 1, arg0[0]);
	}, [endwait]);
	c_panobj_fancy(kr_actor, endwait);
	c_wait(endwait);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_customfunc(function() {
		with (obj_caterpillarchara) {
			ignoredepth = true;
			depth += 10000;
		}
	});
	c_terminatekillactors();
}

if (con == 52 && !instance_exists(obj_cutscene_master)) {
	with (obj_caterpillarchara)
		ignoredepth = false;

	global.flag[leftplot] = plotphase3a;
	global.facing = 0;
	global.interact = 0;
	con = 53;
}
