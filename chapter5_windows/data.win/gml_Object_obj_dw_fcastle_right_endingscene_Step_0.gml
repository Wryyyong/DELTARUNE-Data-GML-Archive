if (!init) {
	init = 1;

	if (global.flag[1455] == 100) {
		with (obj_doorAny) {
			if (doorEntrance == 1)
				doorEntrance = 9;
		}

		with (obj_doorAny) {
			if (doorEntrance == 5)
				x += 560;
		}

		with (instance_create(0, 0, obj_camera_clamper)) {
			xmin = 560;
			image_xscale = 40;
			image_yscale = 20;
		}

		with (obj_castlereflect_manager) {
			add_reflection(other.npc_green.marker);
			add_reflection(other.npc_orange.marker);
		}
	}
}

if (con == 0) {
	if (i_ex(obj_mainchara) && obj_mainchara.x < bbox_right) {
		show_debug_message_concat("cutscene start");
		alarm[0] = 1;
		global.interact = 1;
	}
}

if (con == 1) {
	with (obj_castlereflect_manager) {
		add_sprite_offset(7649, -2, 0);
		add_sprite_offset(122, -7, 0);
		add_sprite_offset(885, -11, 0);
		add_sprite_offset(2525, -11, 0);
		add_sprite_offset(5647, -1, 0);
		substitute_sprite(3350, 7113);
	}

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(true);

	if (su_actor.depth == ra_actor.depth)
		ra_actor.depth++;

	kris_reflection = make_reflection(kr_actor);
	susie_reflection = make_reflection(su_actor);
	ralsei_reflection = make_reflection(ra_actor);
	ralsei_reflection.mindepth += 1;

	with (obj_savepoint)
		scr_lerpvar("cutscene_fade", 0, 1, 30);

	var _assetlayer = layer_get_id("CUTSCENE_ASSETS");
	kr_pos1 = findspriteinfo(spr_krisl_dark, _assetlayer, c_white);
	ra_pos1 = findspriteinfo(spr_ralsei_walk_left, _assetlayer, c_white);
	ra_pos2 = findspriteinfo(spr_ralsei_walk_left, _assetlayer, c_red);
	ra_pos3 = findspriteinfo(spr_ralsei_walk_down, _assetlayer, c_white);
	su_pos1 = findspriteinfo(spr_susie_walk_left_dw, _assetlayer, c_white);
	gr_pos1 = findspriteinfo(spr_enemy_green, _assetlayer, c_white);
	fl_pos1 = findspriteinfo(spr_flowery_walk_downleft_jacket, _assetlayer, c_white);
	var _camlayer = layer_get_id("CUTSCENE_CAMERAS");
	cam_pos1 = findspriteinfo(spr_debug_cameraregionpreview, _camlayer, c_white);
	cam_pos2 = findspriteinfo(spr_debug_cameraregionpreview, _camlayer, c_red);
	cam_pos3 = findspriteinfo(spr_debug_cameraregionpreview, _camlayer, c_lime);
	green_marker = scr_marker_frominstance(gr_pos1, false);
	green_marker.sprite_index = spr_enemy_green_walk;
	green_reflection = make_reflection(green_marker);
	flowery_marker = scr_marker_frominstance(fl_pos1, true);
	flowery_marker.sprite_index = spr_flowery_water;
	flowery_marker.image_speed = 0;
	flowery_marker.image_index = 0;
	flowery_marker.y += 130;
	flowery_marker.x -= 22;
	flowery_marker.visible = false;

	with (obj_castlereflect_manager)
		add_reflection(other.green_marker);

	blackall = scr_marker(-10, -10, spr_whitepx);
	blackall.image_blend = c_black;
	blackall.image_xscale = room_width + 20;
	blackall.image_yscale = room_height + 20;
	blackall.image_alpha = 0;
	var _walktime = 30;
	var _walkdist = abs(kr_actor.x - kr_pos1.x);
	c_sel(ra);
	c_autodepth(true);
	c_markerwalkdirect(green_marker, gr_pos1.x - _walkdist, gr_pos1.y, _walktime, 7469, 0.3);
	c_sel_walkdirect(kr, kr_pos1.x, kr_pos1.y, _walktime);
	c_sel_walkdirect(su, su_pos1.x, su_pos1.y, _walktime);
	c_sel_walkdirect(ra, ra_pos1.x, ra_pos1.y, _walktime);
	c_wait(_walktime + 1);
	c_var_instance(green_marker, "image_speed", 0);
	c_var_instance(green_marker, "image_index", 0);
	c_sel(su);
	c_emote("!", 15, 0, 0);
	c_snd_play(snd_b);
	c_wait(15);
	c_facing("r");
	c_var_instance(green_marker, "sprite_index", spr_enemy_green_wave);
	c_var_instance(green_marker, "image_speed", 0.25);
	c_msgside("top");
	var _suseparation = 80;
	var _sudowny = 14;
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Green^1, hey^1, Green^1! What's up?/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_121_0");
	c_talk_wait();
	c_sel_facing(kr, "r");
	c_sel_facing(ra, "r");
	c_sel_walkdirect(su, gr_pos1.x - _walkdist - _suseparation, su_pos1.y + _sudowny, 20);
	c_wait(20);
	c_var_instance(green_marker, "sprite_index", spr_enemy_green_walk);
	c_var_instance(green_marker, "image_speed", 0);
	c_var_instance(green_marker, "image_index", 0);
	c_wait(10);
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* ..^1. huh^1? You wanted to tell me a recipe.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_133_0");
	c_msgnextloc("\\Ew* ..^1. for some really yummy holiday cookies...?/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_134_0");
	c_sel_spritenext(su, 7447);
	c_talk_wait();
	c_var_instance(green_marker, "sprite_index", spr_green_nods_left);
	c_var_instance(green_marker, "image_speed", 0.25);
	c_wait(4);
	c_snd_play(snd_xylophone_blink);
	c_wait(4);
	c_wait(4);
	c_snd_play(snd_xylophone_blink);
	c_wait(4);
	c_var_instance(green_marker, "image_index", 0);
	c_var_instance(green_marker, "image_speed", 0);
	c_wait(15);
	c_sprite(spr_susie_walk_back_arm_left);
	c_speaker("susie");
	c_msgsetloc(0, "\\EM* Uhh^1, sorry guys^1, I'll be right back!/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_153_0");
	c_talk_wait();
	c_markerwalkdirect(green_marker, gr_pos1.x + 100, gr_pos1.y, 30, 3152, 0.3);
	c_walkdirect((gr_pos1.x + 100) - _suseparation, su_pos1.y + _sudowny, 30);
	c_wait(30);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EI* .../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_162_0");
	c_sel_spritenext(ra, 7649);
	c_msgnextloc("\\E0* I suppose we should..^1. give her some space./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_164_0");
	c_talk_wait();
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Close eyes#and think#about Susie", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_170_0");
	global.choicemsg[1] = stringsetloc("Yeah", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_171_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	c_speaker("none");
	c_msgset(0, "\\C2");
	c_customfunc(make_choice, 0);
	c_waitcustom();
	con = 1.1;
}

if (con == 1.1 && customcon == 1 && global.choice != -1) {
	customcon = 0;
	c_waitcustom_end();
	k_d(3);

	if (global.choice == 0) {
		c_sel_sprite(ra, 605);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\ED* ..^1. h..^1. huh^1? Um^1, if you want to^1! Just.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_192_0");
		c_msgnextloc("\\E9* I was thinking^1, um..^1. maybe this time.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_193_0");
		c_msgnextloc("\\E5* You could..^1. give her some privacy?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_194_0");
	}

	if (global.choice == 1) {
		c_sel_facing(ra, "l");
		c_speaker("ralsei");
		c_msgsetloc(0, "\\Ea* ..^1. It's nice^1, she's..^1. got someone in the real world./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_202_0");
		c_sel_spritenext(ra, 2041);
		c_msgnextloc("\\ED* B-besides you^1, of course^1, Kris!/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_204_0");
		c_sel_spritenext(ra, 605);
	}

	c_msgnextloc("\\EI* .../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_208_0");
	c_sel_spritenext(ra, 7649);
	c_msgnextloc("\\E1* I.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_210_0");
	c_sel_spritenext(ra, 7649);
	c_msgnextloc("\\E2* Maybe^1, I'll go look for some flowers^1, too.../%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_212_0");
	c_sel_spritenext(ra, 513);
	c_talk_wait();
	c_sel(kr);
	c_facing("d");
	c_autofacing(false);
	c_walkdirect(kr_pos1.x, kr_actor.y - 10, 10);
	var _raleavetime = ceil(abs(ra_pos2.x - ra_actor.x) / 4);
	c_sel_walkdirect(ra, ra_pos2.x, ra_actor.y, _raleavetime);
	c_pan(cam_pos1.x, 0, 30);
	c_wait_if(ra_actor, "x", "<", kr_pos1.x);
	c_sel_walkdirect(kr, kr_pos1.x, kr_actor.y, 10);
	c_wait(10);
	c_autofacing(true);
	c_facing("l");
	c_wait(ceil(abs(kr_pos1.x - ra_pos2.x) / 4) + 40);
	c_facing("d");
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Close eyes#and think#about Ralsei", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_238_0");
	global.choicemsg[1] = stringsetloc("Chill", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_239_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	c_speaker("none");
	c_msgset(0, "\\C2");
	c_customfunc(make_choice, 0);
	c_waitcustom();
	con = 1.2;
}

if (con == 1.2 && customcon == 1 && global.choice != -1) {
	customcon = 0;
	c_waitcustom_end();
	k_d(3);

	if (global.choice == 0)
		con = 2;

	if (global.choice == 1)
		con = 1.25;
}

if (con == 1.25) {
	c_speaker("noone");
	c_msgsetloc(0, "* (You chilled...)/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_272_0");
	c_talk_wait();
	c_wait(50);
	c_speaker("noone");
	c_msgsetloc(0, "* (...)/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_277_0");
	c_talk_wait();
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Close eyes#and think#about Ralsei", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_282_0");
	global.choicemsg[1] = stringsetloc("Don't even#if it seems#important", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_283_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	c_speaker("none");
	c_msgset(0, "\\C2");
	c_customfunc(make_choice, 0);
	c_waitcustom();
	con = 1.26;
}

if (con == 1.26 && customcon == 1 && global.choice != -1) {
	customcon = 0;
	c_waitcustom_end();
	k_d(3);

	if (global.choice == 0)
		con = 2;

	if (global.choice == 1)
		con = 1.3;
}

if (con == 1.3) {
	c_wait(40);
	c_sel(su);
	c_setxy(gr_pos1.x, kr_actor.y - 16);
	c_sel_walkdirect(su, su_pos1.x, kr_actor.y - 16, 45);
	c_wait(25);
	c_sel_facing(kr, "r");
	c_wait(10);
	c_sel(su);
	c_sprite(spr_susie_look_down_left_smile_dw);
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Alright^1, I got some^1, uh^1, advice!/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_328_0");
	c_talk_wait();
	c_sprite(spr_susie_walk_left_dw);
	c_wait(15);
	c_sprite(spr_susie_look_back_left);
	c_wait(30);
	c_facing("r");
	c_wait(30);
	c_facing("l");
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* ..^1. where's Ralsei?/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_342_0");
	c_talk_wait();
	c_wait(15);
	c_sprite(spr_susie_surprised_left);
	c_speaker("susie");
	c_msgsetloc(0, "\\EF* Oh snap^1. Wait^1. I just remembered./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_350_0");
	c_msgnextloc("\\EG* We've been walking in hella tall grass./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_351_0");
	c_msgnextloc("\\EK* We should^1, like..^1. check you for mites and fleas./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_352_0");
	c_talk_wait();
	c_sel_walkdirect(su, kr_pos1.x + 22, kr_actor.y - 26, 15);
	c_sel_facing(kr, "d");
	c_wait(25);
	c_sel_spriteimage(kr, 3350, 0, 0.125);
	c_snd_play(snd_noise);
	c_sel(su);
	c_visible(false);
	c_wait(60);
	c_speaker("susie");
	c_msgsetloc(0, "\\EM* ..^1. damn^1, I don't see anything./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_365_0");
	c_talk_wait();
	con = 3;
}

if (con == 2) {
	didralseiside = true;
	c_var_lerp_to_instance(blackall, "image_alpha", 1, 40);
	c_wait(40);
	flowery_reflection = make_reflection(flowery_marker);
	flowery_reflection.offset = 6;
	c_pan(cam_pos2.x, 0, 1);
	c_sel(ra);
	c_setxy(ra_pos3.x, ra_pos3.y);
	c_sprite(spr_ralsei_pray_acting);
	c_autowalk(false);
	c_wait(3);
	c_var_lerp_to_instance(blackall, "image_alpha", 0, 40);
	c_wait(40);
	c_msgside("top");
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ef* Please..^1. please let it change./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_408_0");
	c_msgnextloc("\\Ef* Please..^1. let everything be all right./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_409_0");
	c_msgnextloc("\\Ef* Please..^1. have mercy on them..^1. have mercy on Susie.../%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_410_0");
	c_talk_wait();
	c_customfunc(function() {
		with (flowery_marker) {
			arrived = 0;
			water = instance_create_depth(x + 30, bbox_bottom - 40, depth - 1, obj_utwaterpillar);
			water.spd = 0.75;
			water_reflection = scr_dark_marker_fancy(water.x, water.y, water.sprite_index);
			water_reflection.owner = water.id;
			water_reflection.mindepth = depth;
			water_reflection.wave = 0;
			water_reflection.offset = 0;
			water_reflection.draw_func = method(water_reflection.id, other.draw_reflection);
			snd_play(snd_splash);
			snd_play(snd_splash, 0.7, 0.6);
			snd_play(snd_rocket);
			snd_play(snd_swing, 0.6, 0.8);
		}

		with (obj_watersurface)
			scr_lerpvar("disruption", 5, 2.5, 35);
	});
	c_imageindex(1);
	c_shakeobj();
	c_wait(5);
	c_var_instance(flowery_marker, "visible", true);
	c_var_instance(flowery_marker, "amt", 1);
	c_wait(30);
	spitsound = snd_loop(snd_water_trickle);
	snd_volume(spitsound, 0, 0);
	snd_pitch(spitsound, 0.8);
	c_var_instance(id, "sndtoggle", true);
	c_var_instance(flowery_marker, "sprite_index", spr_flowery_spit_water);
	c_var_instance(flowery_marker, "image_speed", 0.25);
	c_var_lerp_instance(464, "disruption", 4, 1, 160);
	c_wait(40);
	c_var_instance(id, "sndtoggle", true);
	c_var_instance(flowery_marker, "sprite_index", spr_flowery_water);
	c_var_instance(flowery_marker, "image_speed", 0);
	c_var_instance(flowery_marker, "image_index", 0);
	c_var_lerp_to_instance(flowery_marker, "x", fl_pos1.x, 30, 2, "out");
	c_wait(30);
	c_imageindex(2);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EE* Flowery^1, y-you.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_465_0");
	c_facenext("flowery", "3");
	c_msgnextloc("\\E3* Got a lot on your mind^1, huh?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_467_0");
	c_msgcmd("mus", "free");
	c_msgcmd("mus", "initloop", "running_water.ogg", 0);
	c_msgcmd("mus", "volume", 0, 0);
	c_msgcmd("mus", "volume", 1, 30);
	c_facenext("ralsei", "q");
	c_msgnextloc("\\Eq* Aren't you mad^1? Susie and Kris got out of jail./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_469_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0* Only because Aqua and Seth made friends^1. And that's.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_471_0");
	c_msgnextloc("\\E2* Another step closer to understanding each other./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_472_0");
	c_facenext("ralsei", "r");
	c_msgnextloc("\\Er* ..^1. don't act like you have an ACTUAL plan./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_474_0");
	c_talk_wait();
	c_pan(cam_pos3.x, 0, 20);
	c_customfunc(function() {
		with (obj_watersurface)
			scr_lerpvar("disruption", 5, 1, 160);

		with (flowery_marker) {
			ftimer = 0;
			arrived = 0;
			water = instance_create_depth(x + 30, bbox_bottom - 40, depth - 1, obj_utwaterpillar);
			snd_play(snd_splash);
			snd_play(snd_splash, 0.7, 0.6);
			snd_play(snd_rocket);
			snd_play(snd_swing, 0.6, 0.8);
			amt = 1;
			vspeed = -25;
			gravity = 0.95;

			var _jumpOnce = function() {
				if (arrived == 0)
					ftimer++;

				if (arrived == 0 && vspeed > 0 && (y + vspeed) > ystart) {
					show_debug_message_concat("jump took... ", ftimer, " frames");
					y = ystart;
					vspeed = 0;
					gravity = 0;
					arrived = 1;
					snd_play(snd_noise);
				}
			};

			step_func = method(id, _jumpOnce);
		}
	});
	c_wait(3);
	c_var_instance(flowery_marker, "sprite_index", spr_flowery_shrug_spin);
	c_lerp_var_instance(flowery_marker, "image_index", 0, 16, 40);
	c_wait(5);
	c_imageindex(3);
	c_wait_if(flowery_marker, "arrived", "=", 1);
	c_wait(10);
	c_msgstay(6);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0* So what are you up to^1? Praying?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_527_0");
	c_facenext("ralsei", "c");
	c_msgnextloc("\\Ec* ..^1. of course./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_529_0");
	c_msgcmd("imageindex", 4);
	c_msgnextloc("\\Ef* Every chance I get^1, I..^1. pray./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_531_0");
	c_msgcmd("imageindex", 5);
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0* Heh^1. You've got a kind and loving heart^1, Raly./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_534_0");
	c_msgcmd("imageindex", 3);
	c_msgcmd("var", flowery_marker, "sprite_index", 3845);
	c_facenext("ralsei", "m");
	c_msgnextloc("\\Em* Thanks./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_539_0");
	c_msgcmd("imageindex", 9);
	c_facenext("flowery", "3");
	c_msgnextloc("\\E3* ..^1. how much you think doing that helps?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_542_0");
	c_msgcmd("var", flowery_marker, "sprite_index", 7881);
	c_msgcmd("imageindex", 1);
	c_facenext("ralsei", "c");
	c_msgnextloc("\\Ec* I.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_546_0");
	c_msgcmd("imageindex", 9);
	c_msgnextloc("\\Ef* I have to believe^1. It's all I can do./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_548_0");
	c_msgcmd("imageindex", 5);
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2* You sure^1? Maybe you already have everything you need./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_551_0");
	c_msgcmd("var", flowery_marker, "sprite_index", 3845);
	c_msgcmd("imageindex", 1);
	c_msgnextloc("\\E3* Why not just put your faith..^1. in yourself?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_554_0");
	c_msgcmd("imageindex", 10);
	c_facenext("ralsei", "R");
	c_msgnextloc("\\ER* .../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_557_0");
	c_msgcmd("imageindex", 6);
	c_msgnextloc("\\Et* Do you really have SO little self-awareness?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_559_0");
	c_msgcmd("imageindex", 7);
	c_msgnextloc("\\Eu* My \"faith\" is nothing like your..^1. your arrogance!/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_561_0");
	c_msgcmd("imageindex", 8);
	c_msgnextloc("\\ER* You have no way of defeating us^1. Of defeating anyone./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_563_0");
	c_msgcmd("imageindex", 7);
	c_msgnextloc("\\Ef* You know^1, if I let myself go like you^1, I could/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_565_0");
	c_msgcmd("imageindex", 6);
	c_msgnextloc("\\Et* I could burn you down in an instant!/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_567_0");
	c_msgcmd("imageindex", 8);
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2* ..^1. but you haven't./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_570_0");
	c_msgcmd("var", flowery_marker, "sprite_index", 3937);
	c_msgcmd("imageindex", 10);
	c_facenext("ralsei", "8");
	c_msgnextloc("\\E8* ..^1. only because it would make everything worse./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_574_0");
	c_msgcmd("imageindex", 6);
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2* It's because you wanna see if I can win^1, right?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_577_0");
	c_msgcmd("var", flowery_marker, "sprite_index", 3845);
	c_msgcmd("imageindex", 10);
	c_msgnextloc("\\E0* If I can stop you..^1. and defy fate./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_580_0");
	c_facenext("ralsei", "l");
	c_msgnextloc("\\El* I/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_582_0");
	c_msgcmd("imageindex", 6);
	c_msgnextloc("\\Ea* ..^1. no one can do the impossible./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_584_0");
	c_msgcmd("imageindex", 9);
	c_facenext("flowery", "3");
	c_msgnextloc("\\E3* Says the impossibility himself./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_587_0");
	c_msgcmd("imageindex", 10);
	c_facenext("ralsei", "8");
	c_msgnextloc("\\E8* .../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_590_0");
	c_msgcmd("imageindex", 9);
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0* Hey^1, smile again^1. I know no matter what.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_593_0");
	c_msgnextloc("\\E3* You guys are gonna save the world./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_594_0");
	c_facenext("ralsei", "a");
	c_msgnextloc("\\Ea* ..^1. I suppose so./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_596_0");
	c_msgcmd("imageindex", 5);
	c_facenext("flowery", "3");
	c_msgnextloc("\\E3* .../%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_599_0");
	c_talk_wait();
	c_wait(25);
	c_snd_play(snd_wing);
	c_var_instance(flowery_marker, "sprite_index", spr_flowery_offer_tickets);
	c_var_lerp_to_instance(flowery_marker, "image_index", 4, 10);
	c_wait(10);
	c_wait(25);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0* Here^1. Take this before I go./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_611_0");
	c_msgcmd("imageindex", 12);
	c_talk_wait();
	c_wait(20);
	c_msgstay(6);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\ED* Huh?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_619_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0* Drink vouchers for the cafe^1. Pick your fav./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_621_0");
	c_msgcmd("imageindex", 10);
	c_facenext("ralsei", "1");
	c_msgnextloc("\\E1* Haha^1, I bet Susie would like the root drink^1, and.../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_624_0");
	c_msgcmd("imageindex", 11);
	c_msgnextloc("\\Ea* ..^1. and Kris.../%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_626_0");
	c_msgcmd("imageindex", 12);
	c_talk_wait();
	c_var_lerp_instance(flowery_marker, "image_index", 0, 4, 10);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0* You wanted to try this one^1, right^1? Blue-and-pink./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_633_0");
	c_facenext("ralsei", "D");
	c_msgnextloc("\\ED* H-huh^1? No^1, I..^1. how did you know that?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_635_0");
	c_msgcmd("imageindex", 10);
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2* You were looking at it the longest./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_638_0");
	c_msgcmd("imageindex", 12);
	c_msgnextloc("\\E0* Just get your fav^1, and don't worry about Kris./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_640_0");
	c_talk_wait();
	c_snd_play(snd_noise);
	c_spriteimage(885, 0);
	c_var_lerp_instance(ra_actor, "image_index", 0, 2, 12);
	c_wait_if(ra_actor, "image_index", ">", 1.5);
	c_var_instance(ra_actor, "sprite_index", spr_ralsei_flowery_boop);
	c_var_instance(ra_actor, "image_index", 0);
	c_var_instance(flowery_marker, "visible", false);
	c_wait(35);
	c_autowalk(false);
	c_imageindex(1);
	c_snd_play(snd_xylophone_blink);
	c_wait(4);
	c_imageindex(2);
	c_wait(4);
	c_imageindex(3);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E2* Got it^1, Princess?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_666_0");
	c_facenext("ralsei", "l");
	c_msgnextloc("\\El* .../", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_668_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0* Ciao!/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_670_0");
	c_msgcmd("var", flowery_marker, "sprite_index", 8233);
	c_msgcmd("var", flowery_marker, "image_index", 0);
	c_msgcmd("var", flowery_marker, "visible", true);
	c_msgcmd("var", flowery_marker, "visible", true);
	c_msgsprite(ra, 2525, 2, 0);
	c_talk_wait();
	c_customfunc(function() {
		with (flowery_marker) {
			arrived = 0;
			sprite_index = spr_flowery_shrug_spin;
			image_speed = 0.25;
			amt = 1;
			vspeed = -15;
			gravity = 1.05;

			var _jumpOnce = function() {
				if (arrived == 0 && vspeed > 0 && (y + vspeed) > (ystart + 130)) {
					y = ystart + 130;
					vspeed = 0;
					gravity = 0;
					arrived = 1;
					water = instance_create_depth(bbox_left + 20, bbox_bottom - 20, depth - 1, obj_utwaterpillar);
					water.scale = 2;
					snd_play(snd_splash);
					snd_play(snd_splash, 0.7, 0.6);
					snd_play(snd_rocket);
					snd_play(snd_swing, 0.6, 0.8);
					scr_doom(id, 4);
				}
			};

			step_func = method(id, _jumpOnce);
		}
	});
	c_wait(70);
	c_var_lerp_to_instance(blackall, "image_alpha", 1, 40);
	c_wait(40);
	c_pan(cam_pos1.x, 0, 1);
	c_sel(kr);
	c_setxy(kr_pos1.x, kr_pos1.y);
	c_facing("d");
	c_sel_spriteimage(kr, 3350, 0, 0.125);
	c_sel(su);
	c_setxy(kr_pos1.x + 22, kr_actor.y - 26);
	c_facing("l");
	c_visible(false);
	c_wait(25);
	c_wait(5);
	c_mus2("volume", 0, 40);
	c_var_lerp_to_instance(blackall, "image_alpha", 0, 40);
	c_wait(40);
	con = 3;
}

if (con == 3) {
	c_sel(ra);
	c_setxy(ra_pos2.x, kr_actor.y - 12);
	c_autowalk(true);
	c_autofacing(false);
	c_sprite(spr_ralsei_walk_tickets_blushmad);
	var _rawalktime = ceil(abs(ra_pos2.x - (ra_pos2.x + 100)) / 4);
	c_walkdirect(ra_pos2.x + 100, kr_actor.y - 12, _rawalktime);
	c_wait(_rawalktime);
	c_spriteimage(4532, 0);
	c_wait(30);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\ED* What are you two doing?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_742_0");
	c_facenext("susie", "L");
	c_msgnextloc("\\EL* Checking for mites and fleas./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_744_0");
	c_talk_wait();
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\E2* Idiot./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_750_0");
	c_facenext("ralsei", "K");
	c_msgnextloc("\\EK* Umm^1, find any?/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_752_0");
	c_spritenext(4773, 0);
	c_facenext("susie", "K");
	c_msgnextloc("\\EK* Ugh..^1. not yet./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_755_0");
	c_talk_wait();
	c_walkdirect(ra_pos2.x + 180, kr_actor.y - 12, 15);
	c_wait(15);
	c_spriteimage(6721, 0);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EJ* I^1, um^1, got free drink vouchers for the cafe./%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_764_0");
	c_talk_wait();
	c_sel(kr);
	c_imagespeed(0);
	c_wait(20);
	c_sel(kr);
	c_facing("l");
	c_imagespeed(0);
	c_imageindex(0);
	c_sel(su);
	c_visible(true);
	c_facing("l");
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Huh^1? Really^1? Awesome!/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_771_0");
	c_talk_wait();
	c_sel(ra);
	c_walkdirect(kr_pos1.x - 60, kr_actor.y - 12, 20);
	c_wait(20);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E2* Susie^1, you can have the purple one!/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_777_0");
	c_msgnextloc("\\E1* And^1, um^1, Kris.../%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_778_0");
	c_spritenext(8533);
	c_talk_wait();
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Green and#yellow one", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_785_0");
	global.choicemsg[1] = stringsetloc("Blue and#pink one", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_786_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	c_speaker("none");
	c_msgset(0, "\\C2");
	c_customfunc(make_choice, 0);
	c_waitcustom();
	con = 3.1;
}

if (con == 3.1 && customcon == 1 && global.choice != -1) {
	customcon = 0;
	c_waitcustom_end();
	k_d(3);

	if (global.choice == 0) {
		scr_flag_set(1850, 1);
		c_sel_spriteimage(ra, 4773, 0);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\ED* Umm^1, of course^1, Kris...!/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_808_0");
		c_msgnextloc("\\E2* Great^1! Then^1, I'll take the blue-and-pink one...!/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_809_0");
		c_msgnextloc("\\E1* (Kris..^1. has me in mind^1, too^1, Flowery.)/", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_810_0");
		c_msgsprite(ra, 6652, 0, 0);
		c_msgnextloc("\\E2* (..^1. I know it.)/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_812_0");
	}

	if (global.choice == 1) {
		scr_flag_set(1850, 2);
		c_sel_walkdirect(su, 940, su_pos1.y, 10);
		c_autofacing(false);
		c_wait(11);
		c_addxy(-18, 4);
		c_sel_spriteimage(su, 615, 0);
		c_autowalk(false);
		c_wait(3);
		c_imageindex(1);
		c_snd_play(snd_noise);
		c_sel(kr);
		c_addxy(-2, 0);
		c_wait(3);
		c_sel(kr);
		c_addxy(2, 0);
		c_sel(su);
		c_imageindex(0);
		c_speaker("susie");
		c_msgsetloc(0, "\\EM* Hey^1. Ralsei obviously wants that one^1, dumbass./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_835_0");
		c_msgnextloc("\\E2* You're always choosing stuff^1, let him have this one./", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_836_0");
		c_sel_spritenext(su, 582, 0);
		c_msgcmd("addxy", 18, -4);
		c_facenext("ralsei", "D");
		c_msgnextloc("\\ED* Th..^1. thanks^1, Susie!/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_840_0");
	}

	c_talk_wait();
	c_sel(ra);
	c_autowalk(true);

	if (global.choice == 0) {
		c_sel_walkdirect_speed(su, su_pos1.x, kr_actor.y - 16, 4);
		c_wait_if(su_actor, "x", ">=", su_pos1.x);
		c_sel_facing(su, "l");
	}

	c_sel_walkdirect_speed(ra, ra_pos1.x, kr_actor.y - 12, 4);
	c_wait_if(ra_actor, "x", ">=", ra_pos1.x);
	c_sel_facing(su, "l");
	c_sel_facing(ra, "l");
	c_actortokris();
	c_actortocaterpillar();
	c_panobj(1200, 5);
	c_wait(5);
	c_pannable(false);
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Free drinks^1, let's go!/%", "obj_dw_fcastle_right_endingscene_slash_Step_0_gml_868_0");
	c_talk_wait();
	c_terminatekillactors();
	con = 4;
}

if (con == 4 && !i_ex(obj_cutscene_master)) {
	show_debug_message_concat("cutscene ended");

	with (obj_savepoint)
		scr_lerpvar("cutscene_fade", 1, 0, 30);

	global.interact = 0;
	global.facing = 0;

	if (plot_check_on)
		scr_flag_set(plot_flag, plot_post);

	con = 999;
}

if (sndtoggle) {
	if (audio_sound_get_gain(spitsound) == 0)
		snd_volume(spitsound, 1.3, 0);
	else
		snd_stop(spitsound);

	sndtoggle = false;
}
