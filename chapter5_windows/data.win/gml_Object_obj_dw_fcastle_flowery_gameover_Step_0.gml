if (con < 0)
	exit;

if (_flowery_float) {
	if (fl_actor != -4) {
		if (_flowery_hover) {
			_flowery_hover_siner += 0.16;
			fl_actor.y = _flowery_y_target + (sin(_flowery_hover_siner) * 6);
		} else {
			fl_actor.y = scr_movetowards(fl_actor.y, _flowery_y_target, 16);
		}
	}
}

if (con == 0) {
	con = 1;
	alarm[0] = 1;
}

if (con == 2 && !d_ex()) {
	con = 10;

	if (scene_counter == 1) {
		con = 20;
	} else if (scene_counter == 2) {
		con = 30;
	} else if (scene_counter == 3) {
		con = 40;
	} else if (scene_counter >= 4) {
		con = 50;
		_flowery_float = false;
	}

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	fl = actor_count + 1;
	fl_actor = instance_create(374, 870, obj_actor);
	scr_actor_setup(fl, fl_actor, "flowery");
	fl_actor.sprite_index = spr_flowery_float;
	c_sel(fl);
	c_autowalk(0);
	c_imageindex(2);

	if (scene_counter >= 4) {
		c_sel(fl);
		c_visible(0);
	}

	c_pannable(1);
	c_pan(80, 800, 1);
	var kr_x_pos = 430;
	var kr_y_pos = 1015;
	c_sel(kr);
	c_sprite(spr_kris_dw_landed);
	c_setxy(kr_x_pos, kr_y_pos);
	var su_x_pos = kr_x_pos - 70;
	var su_y_pos = kr_y_pos - 13;
	c_sel(su);
	c_sprite(spr_susie_dw_landed);
	c_setxy(su_x_pos, su_y_pos);
	var ra_x_pos = kr_x_pos - 110;
	var ra_y_pos = kr_y_pos - 9;
	c_sel(ra);
	c_sprite(spr_ralsei_kneel_serious);
	c_setxy(ra_x_pos, ra_y_pos);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 30);
	c_wait(60);
	c_waitcustom();
}

if (con == 10 && !d_ex() && customcon == 1) {
	con = 80;
	customcon = 0;
	_green_marker = scr_dark_marker(camerax() - 80, 1000, spr_enemy_green_walk_right);

	with (_green_marker) {
		scr_depth();
		visible = 0;
	}

	var items_used = false;

	if (variable_global_exists("flowery_battle_items_used"))
		items_used = global.flowery_battle_items_used;

	c_waitcustom_end();
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ef* We..^1. we lost.../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_118_0");
	c_talk_wait();
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_float_shrug_shake_right);
	c_halt();
	c_speaker("flowery_s");
	c_fefc(0, 0);
	c_msgsetloc(0, "* Heh^1. Get a chance./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_120_0");
	c_msgnextloc("* You're earlier than a 100 years to beat me./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_121_0");
	c_msgnextloc("* Now beat like a tree and leave./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_122_0");
	c_msgnextloc("* ..^1. your time's over./%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_123_0");
	c_talk();
	c_wait_box(1);
	c_sel(fl);
	c_imagespeed(0.2);
	c_wait_box(2);
	c_sel(fl);
	c_sprite(spr_flowery_float);
	c_imageindex(2);
	c_imagespeed(0);
	c_wait_box(3);
	c_sel(fl);
	c_sprite(spr_flowery_float_head_down_right);
	c_halt();
	c_wait_talk();
	c_var_instance(id, "_flowery_hover", false);
	c_var_instance(id, "_flowery_float", false);
	c_customfunc(function() {
		with (fl_actor)
			scr_afterimager(10, 2, true);
	});
	c_sndplay(snd_spearappear);
	c_var_lerp_to_instance(fl_actor, "y", 600, 12, 2, "out");
	c_wait(12);
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_facing("d");
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("d");
	c_setxy(371, su_actor.y);
	c_sel(kr);
	c_facing("d");
	c_setxy(kr_actor.x, 1018);
	c_wait(30);

	if (items_used) {
		c_sel(su);
		c_sprite(spr_susie_down_head_tilted);
		c_speaker("susie");
		c_msgsetloc(0, "\\EV* Damnit^1, we wasted those items.../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_162_0");
		c_talk_wait();
		c_var_instance(_green_marker, "visible", 1);
		c_var_instance(_green_marker, "image_speed", 0.2);
		c_var_lerp_instance(_green_marker, "x", _green_marker.xstart, 190, 60);
		c_wait(30);
		c_sel(ra);
		c_sprite(spr_ralsei_surprised_left);
		c_sel(su);
		c_sprite(spr_susie_surprised_left);
		c_sel(kr);
		c_facing("l");
		c_wait(30);
		c_var_instance(_green_marker, "image_speed", 0);
		c_var_instance(_green_marker, "image_index", 0);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\ED* Huh^1? Green^1? You cooked back up all the items we used!?/%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_185_0");
		c_talk_wait();
		c_var_instance(_green_marker, "sprite_index", spr_green_nods);
		c_var_instance(_green_marker, "image_speed", 0.2);
		c_sel(su);
		c_sprite(spr_susie_walk_left_dw);
		c_sel(ra);
		c_sprite(spr_ralsei_walk_left);
		c_wait(30);
		c_var_instance(_green_marker, "image_speed", 0);
		c_wait(15);
		c_sel(ra);
		c_sprite(spr_ralsei_walk_left_smile);
		c_sel(su);
		c_sprite(spr_susie_walk_back_arm_left);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* You're the best^1, Green.../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_209_0");
		c_talk_wait();
		c_var_instance(_green_marker, "sprite_index", spr_enemy_green_walk);
		c_var_instance(_green_marker, "image_speed", 0.2);
		c_var_lerp_instance(_green_marker, "x", 190, _green_marker.xstart, 60);
		c_wait(30);
		c_sel(su);
		c_sprite(spr_susie_walk_left_dw);
		c_sel(ra);
		c_sprite(spr_ralsei_walk_left);
		c_wait(30);
	}

	c_sel(ra);
	c_sprite(spr_ralsei_mad_right_lookdown);
	c_halt();
	c_sel(su);
	c_facing("r");
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ej* ..^1. Kris^1. You're not holding back^1, are you?/", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_237_0");
	c_msgnextloc("\\Ek* We can beat him this time^1. I know it./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_238_0");
	c_msgnextloc("\\EE* Let's go./%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_239_0");
	c_talk_wait();
	c_customfunc(function() {
		with (_green_marker)
			instance_destroy();
	});
	c_waitcustom();
}

if (con == 20 && !d_ex() && customcon == 1) {
	con = 80;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("ralsei");
	c_msgsetloc(0, "\\ER* Darnit...!/%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_260_0");
	c_talk_wait();
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_float_shrug_shake_right);
	c_halt();
	c_speaker("flowery_s");
	c_fefc(0, 0);
	c_msgsetloc(0, "* This isn't a school for weaklings./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_262_0");
	c_msgnextloc("* Kris^1, you can train in an other life./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_263_0");
	c_msgnextloc("* ..^1. this one's already over./%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_264_0");
	c_talk();
	c_wait_box(1);
	c_sel(fl);
	c_imagespeed(0.2);
	c_wait_box(2);
	c_sel(fl);
	c_sprite(spr_flowery_float_head_down_right);
	c_halt();
	c_wait_talk();
	c_var_instance(id, "_flowery_hover", false);
	c_var_instance(id, "_flowery_float", false);
	c_customfunc(function() {
		with (fl_actor)
			scr_afterimager(10, 2, true);
	});
	c_sndplay(snd_spearappear);
	c_var_lerp_to_instance(fl_actor, "y", 600, 12, 2, "out");
	c_wait(12);
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_facing("d");
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("d");
	c_setxy(371, su_actor.y);
	c_sel(kr);
	c_facing("d");
	c_setxy(kr_actor.x, 1018);
	c_wait(30);
	c_sel(ra);
	c_sprite(spr_ralsei_mad_right_lookdown);
	c_halt();
	c_sel(su);
	c_facing("r");
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ei* ..^1. you're not gonna let him say that^1, are you?/%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_305_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 30 && !d_ex() && customcon == 1) {
	con = 80;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("ralsei");
	c_msgsetloc(0, "\\ER* .../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_321_0");
	c_talk_wait();
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_float_shrug_shake_right);
	c_halt();
	c_speaker("flowery_s");
	c_fefc(0, 0);
	c_msgsetloc(0, "* Hey^1, shall we see that face again?/", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_323_0");
	c_msgnextloc("* Some times make me think you LIKE losing^1, Raly./%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_324_0");
	c_talk();
	c_wait_box(1);
	c_sprite(spr_flowery_float_head_down_right);
	c_halt();
	c_wait_talk();
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\El* I..^1. y-you.../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_326_0");
	c_talk_wait();
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_float_shrug_shake_right);
	c_halt();
	c_speaker("flowery_s");
	c_fefc(0, 0);
	c_msgsetloc(0, "* You enjoy seeing me win^1, don't you?/%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_328_0");
	c_talk_wait();
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E8* .../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_330_0");
	c_talk_wait();
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_float_head_down_right);
	c_halt();
	c_speaker("flowery_s");
	c_fefc(0, 0);
	c_msgsetloc(0, "* ..^1. and yet^1, you still want to wipe my face's smile./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_332_0");
	c_msgnextloc("* What a mystery^1. Kris^1, you better figure him out./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_333_0");
	c_msgnextloc("* 'Cause he doesn't even understand himself.../%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_334_0");
	c_talk();
	c_wait_box(1);
	c_sel(fl);
	c_sprite(spr_flowery_float);
	c_imageindex(2);
	c_wait_box(2);
	c_sel(fl);
	c_sprite(spr_flowery_float_head_down_right);
	c_halt();
	c_wait_talk();
	c_var_instance(id, "_flowery_hover", false);
	c_var_instance(id, "_flowery_float", false);
	c_customfunc(function() {
		with (fl_actor)
			scr_afterimager(10, 2, true);
	});
	c_sndplay(snd_spearappear);
	c_var_lerp_to_instance(fl_actor, "y", 600, 12, 2, "out");
	c_wait(12);
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_facing("d");
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("d");
	c_setxy(371, su_actor.y);
	c_sel(kr);
	c_facing("d");
	c_setxy(kr_actor.x, 1018);
	c_wait(30);
	c_sel(ra);
	c_facing("r");
	c_sel(su);
	c_facing("r");
	c_wait(15);
	c_waitcustom();
}

if (con == 40 && !d_ex() && customcon == 1) {
	con = 80;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("flowery_s");
	c_fefc(0, 0);
	c_msgsetloc(0, "* ..^1. no more words./", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_388_0");
	c_msgnextloc("* Just realize^1. Flowers are the real heroes./%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_389_0");
	c_talk();
	c_wait_box(1);
	c_sel(fl);
	c_sprite(spr_flowery_float_head_down_right);
	c_halt();
	c_wait_talk();
	c_var_instance(id, "_flowery_hover", false);
	c_var_instance(id, "_flowery_float", false);
	c_customfunc(function() {
		with (fl_actor)
			scr_afterimager(10, 2, true);
	});
	c_sndplay(snd_spearappear);
	c_var_lerp_to_instance(fl_actor, "y", 600, 12, 2, "out");
	c_wait(12);
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_facing("d");
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("d");
	c_setxy(371, su_actor.y);
	c_sel(kr);
	c_facing("d");
	c_setxy(kr_actor.x, 1018);
	c_wait(15);
	c_sel(ra);
	c_facing("r");
	c_sel(su);
	c_facing("r");
	c_wait(15);
	c_waitcustom();
}

if (con == 50 && !d_ex() && customcon == 1) {
	con = 80;
	customcon = 0;
	c_waitcustom_end();
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_facing("d");
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("d");
	c_setxy(371, su_actor.y);
	c_sel(kr);
	c_facing("d");
	c_setxy(kr_actor.x, 1018);
	c_wait(15);
	c_sel(ra);
	c_facing("r");
	c_sel(su);
	c_facing("r");
	c_wait(15);
	c_waitcustom();
}

if (con == 80 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(17);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.tempflag[94]++;
	scr_flag_set(1881, global.tempflag[94]);
	global.tempflag[98] = 2;
	var dw29_event = instance_create(0, 0, obj_ch5_DW29);
}

if (con == 200 && !d_ex() && global.interact == 0) {
	con = 210;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Flowery#voiceclips#on", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_630_0");
	global.choicemsg[1] = stringsetloc("No", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_631_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a couple of flowery hairclips that say VOICE.)/", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_636_0");
	msgnextloc("* (Put on the FLOWERY VOICE CLIPS?)/", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_637_0");
	msgnext("\\C2 ");
	d = d_make();
}

if (con == 210 && global.choice != -1) {
	con = -1;
	k_d(3);

	if (global.choice == 0) {
		con = 220;
		scr_speaker("no_name");
		msgsetloc(0, "* (You reluctantly attached them to Ralsei where he can't see.)/", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_652_0");
		msgnextloc("* (Flowery voiceclips are now ON...)/%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_653_0");
		d_make();
	} else {
		con = 310;
		scr_speaker("no_name");
		msgsetloc(0, "* (You ignored them.)/", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_659_0");
		msgnextloc("* (Ralsei also ignored them a lot.)/%", "obj_dw_fcastle_flowery_gameover_slash_Step_0_gml_660_0");
		d_make();
	}
}

if (con == 220 && !d_ex()) {
	con = -1;
	scr_delay_var("con", 310, 60);
	scr_flag_set(1391, 2);
	scr_flag_set(1912, 1);
	snd_play_flowery(204, 0.3);
	snd_play_flowery(228, 0.3);
	snd_play_flowery(244, 0.3);

	with (_shine_marker)
		instance_destroy();

	with (_shine_readable)
		instance_destroy();
}

if (con == 310 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
