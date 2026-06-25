if (napstablook_npc != -4) {
	if (napstablook_hover) {
		napstablook_siner++;
		napstablook_npc.y = napstablook_npc.ystart + (sin(napstablook_siner / 10) * 4);
	}
}

if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 15;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Yes", "obj_town_south_strength_slash_Step_0_gml_24_0");
	global.choicemsg[1] = stringsetloc("#No", "obj_town_south_strength_slash_Step_0_gml_25_0");
	global.choicemsg[2] = stringsetloc("Aren't you a cop", "obj_town_south_strength_slash_Step_0_gml_26_0");
	global.choicemsg[3] = stringset("");
	scr_speaker("napstablook");

	if (scr_flag_get(1450) == 0) {
		scr_flag_set(1450, 1);
		msgsetloc(0, "* hi..^1. this is the strength tester.../", "obj_town_south_strength_slash_Step_0_gml_35_0");
		msgnextloc("* ..^1. usually undyne runs this.../", "obj_town_south_strength_slash_Step_0_gml_36_0");
		msgnextloc("* but^1, also^1, she usually breaks it..^1. and no one gets to use it/", "obj_town_south_strength_slash_Step_0_gml_37_0");
		msgnextloc("* .../", "obj_town_south_strength_slash_Step_0_gml_38_0");
		msgnextloc("* do you want me to show you how to play...?/", "obj_town_south_strength_slash_Step_0_gml_39_0");
	} else {
		msgsetloc(0, "* oh..^1. do you want to know how to use the strength tester?/", "obj_town_south_strength_slash_Step_0_gml_42_0");
	}

	msgnext("\\C3");
	d_make();
}

if (con == 15 && global.choice != -1) {
	con = 100;
	customcon = 0;
	k_d(3);

	if (global.choice == 0) {
		scr_speaker("napstablook");
		msgsetloc(0, "* oh...^1. okay/", "obj_town_south_strength_slash_Step_0_gml_59_0");
		msgnextloc("* .../", "obj_town_south_strength_slash_Step_0_gml_60_0");
		msgnextloc("* oh..^1. my hands are phasing through the hammer.../", "obj_town_south_strength_slash_Step_0_gml_61_0");
		msgnextloc("* oh..^1. i can't pick it up.../", "obj_town_south_strength_slash_Step_0_gml_62_0");
		msgnextloc("* oh.../", "obj_town_south_strength_slash_Step_0_gml_63_0");
		msgnextloc("* .../", "obj_town_south_strength_slash_Step_0_gml_64_0");
		msgnextloc("* anyway^1, that's the gist of it./%", "obj_town_south_strength_slash_Step_0_gml_65_0");
	} else if (global.choice == 1) {
		scr_speaker("napstablook");
		msgsetloc(0, "* phew./%", "obj_town_south_strength_slash_Step_0_gml_69_0");
	} else if (global.choice == 2) {
		scr_speaker("napstablook");
		msgsetloc(0, "* shhh..^1. not too loud.../", "obj_town_south_strength_slash_Step_0_gml_73_0");
		msgnextloc("* i've infiltrated the gang of the wet nose bandits/", "obj_town_south_strength_slash_Step_0_gml_74_0");
		msgnextloc("* actually^1, they think that they've infiltrated the police/", "obj_town_south_strength_slash_Step_0_gml_75_0");
		msgnextloc("* but don't let them know that./%", "obj_town_south_strength_slash_Step_0_gml_76_0");
	}

	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1381) == 0)
		scr_flag_set(1381, 1);

	scr_speaker("no_name");
	msgsetloc(0, "* Heh heh^1, the police have lost their bite without ol' pointy teeth./", "obj_town_south_strength_slash_Step_0_gml_95_0");
	msgnextloc("* Now^1, we've infiltrated them completely.../%", "obj_town_south_strength_slash_Step_0_gml_96_0");
	var d = d_make();
	d.side = 0;
}

if (con == 22 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Actually^1, they think that they've infiltrated us^1, but the truth is.../", "obj_town_south_strength_slash_Step_0_gml_106_0");
	msgnextloc("* We actually infiltrated them infiltrating us..^1. I think^1. I don't know./", "obj_town_south_strength_slash_Step_0_gml_107_0");
	msgnextloc("* All I know is we really like each other./%", "obj_town_south_strength_slash_Step_0_gml_108_0");
	var d = d_make();
	d.side = 0;
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1380) == 0)
		scr_flag_set(1380, 1);

	scr_speaker("no_name");
	msgsetloc(0, "* (..^1. the truth is^1, this ghost couldn't get the power tester set up alone^1, so...)/", "obj_town_south_strength_slash_Step_0_gml_125_0");
	msgnextloc("* (..^1. we took pity and dug them out of trouble.)/%", "obj_town_south_strength_slash_Step_0_gml_126_0");
	var d = d_make();
	d.side = 0;
}

if (con == 32 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (In return^1, they got cut up hot dogs in dog food for us...!)/%", "obj_town_south_strength_slash_Step_0_gml_136_0");
	var d = d_make();
	d.side = 0;
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* You know^1, famously^1, I can't see anything unless it's moving.../", "obj_town_south_strength_slash_Step_0_gml_148_0");
	msgnextloc("* So let's see you MOVE that Power Tester^1! C'mon^1, I smell human muscles!/%", "obj_town_south_strength_slash_Step_0_gml_149_0");
	var d = d_make();
	d.side = 0;
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 51;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(100, cameray(), 20);
	var kr_x_pos = 276;
	var kr_y_pos = 110;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_autodepth(0);
	c_depth(kr_actor.depth - 10);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 28;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = kr_x_pos - 54;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 4);
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(30);
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Me and#Susie", "obj_town_south_strength_slash_Step_0_gml_199_0"), stringsetloc("#Me and#Noelle", "obj_town_south_strength_slash_Step_0_gml_200_0"), stringsetloc("You two!", "obj_town_south_strength_slash_Step_0_gml_201_0"), stringsetloc("No one", "obj_town_south_strength_slash_Step_0_gml_202_0")];
	scr_choiceradjust(undefined, 14, undefined, 14);
	c_speaker("no_name");
	c_msgsetloc(0, "* (This tester tests the strength of your bonds!)/", "obj_town_south_strength_slash_Step_0_gml_206_0");
	c_msgnextloc("* (Hit it together with your partner to win!)/", "obj_town_south_strength_slash_Step_0_gml_207_0");
	c_facenext("noelle", 3);
	c_msgnextloc("\\E3* Umm..^1. who should do the hammer game together?/", "obj_town_south_strength_slash_Step_0_gml_209_0");
	c_msgnext("\\C4");
	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 51 && global.choice != -1 && customcon == 1) {
	con = -1;
	customcon = 0;
	k_d(3);
	scr_flag_set(1382, global.choice + 1);
	c_waitcustom_end();

	if (global.choice == 0)
		con = 52;

	if (global.choice == 1)
		con = 56;

	if (global.choice == 2)
		con = 54;

	if (global.choice == 3)
		con = 90;

	c_waitcustom();
}

if (con == 52 && !d_ex() && customcon == 1) {
	con = 53;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("susie");
	c_msgsetloc(0, "\\E2* Heh^1, you know we got this./%", "obj_town_south_strength_slash_Step_0_gml_264_0");
	c_talk_wait();
	c_sel(no);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(no_actor.x, no_actor.y + 40, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_sel(su);
	c_autowalk(0);
	c_autodepth(0);
	c_depth(kr_actor.depth - 10);
	c_imagespeed(0.2);
	c_walkdirect(216, 100, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_sel(kr);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(270, 106, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_wait(30);
	c_snd_play(snd_noise);
	c_var_instance(hammer_left, "visible", false);
	c_var_instance(hammer_right, "visible", false);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_hammer_raise_right);
	c_sel(kr);
	c_autowalk(0);
	c_sprite(spr_kris_pick_up_left);
	c_wait(6);
	c_sprite(spr_kris_hammer_hit_left);
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\E0* Whenever you're ready./%", "obj_town_south_strength_slash_Step_0_gml_312_0");
	c_talk_wait();
	c_customfunc(function() {
		strength_tester_active = true;
		scr_var_delay("hit_ready", true, 15);
	});
	c_waitcustom();
}

if (con == 53 && customcon == 1) {
	if (strength_tester_active) {
		if (hit_ready) {
			if (button1_p()) {
				hit_ready = false;
				kris_hammer_raise = true;
			}
		}

		if (kris_hammer_raise) {
			kris_hammer_timer++;

			if (kris_hammer_timer == 1) {
				with (kr_actor)
					scr_lerpvar("image_index", image_index, 5, 12);
			}

			if (kris_hammer_timer == 31) {
				with (su_actor) {
					sprite_index = spr_susie_hammer_walk;
					image_speed = 0.2;
					scr_lerpvar("x", x, 240, 6);
					scr_delay_var("image_speed", 0, 6);
					scr_delay_var("image_index", 0, 6);
				}
			}

			if (kris_hammer_timer == 39) {
				with (su_actor) {
					sprite_index = spr_susie_hammer_hit_kris;
					image_speed = 0;
					scr_lerpvar("image_index", 0, 2, 12);
					scr_script_delayed(snd_play, 12, snd_squeaky);
				}

				with (kr_actor) {
					scr_delay_var("image_index", 0, 10);
					scr_script_delayed(scr_shakeobj, 10);
				}
			}

			if (kris_hammer_timer == 60) {
				scr_speaker("susie");
				msgsetloc(0, "\\E9* Heh^1, got ya./%", "obj_town_south_strength_slash_Step_0_gml_380_0");
				d_make();
			}

			if (kris_hammer_timer >= 60) {
				if (button1_p()) {
					with (obj_writer)
						instance_destroy();

					with (obj_dialoguer)
						instance_destroy();

					con = 55;
				}
			}
		}
	}
}

if (con == 55 && customcon == 1 && !d_ex()) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	var hit_speed = 4;

	repeat (12) {
		c_sel(su);
		c_depth(kr_actor.depth + 20);
		c_halt();
		c_sel(kr);
		c_sprite(spr_kris_hammer_hit_susie);
		c_var_lerp_to("image_index", 2, 2 * hit_speed);
		c_customfunc(function(arg0) {
			scr_script_delayed(snd_play, 2 * arg0, snd_squeaky);
		}, hit_speed);
		c_wait(4 * hit_speed);
		c_sel(kr);
		c_halt();
		c_sel(su);
		c_depth(kr_actor.depth - 20);
		c_sprite(spr_susie_hammer_hit_kris);
		c_var_lerp_to("image_index", 2, 2 * hit_speed);
		c_customfunc(function(arg0) {
			scr_script_delayed(snd_play, 2 * arg0, snd_squeaky);
		}, hit_speed);
		c_wait(4 * hit_speed);
		hit_speed = clamp(hit_speed * 0.5, 1, 2);
	}

	c_sel(su);
	c_halt();
	c_wait(8);
	c_snd_play(snd_noise);
	c_sel(su);
	c_sprite(spr_susie_kneel);
	c_flip("x");
	c_addxy(-6, 0);
	c_shakeobj();
	c_sel(kr);
	c_sprite(spr_kris_pick_up);
	c_shakeobj();
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\EL* Heh..^1. not bad./", "obj_town_south_strength_slash_Step_0_gml_474_0");
	c_msgnextloc("\\E7* Actually^1, I think that totally healed me./", "obj_town_south_strength_slash_Step_0_gml_475_0");
	c_facenext("noelle", 17);
	c_msgnextloc("\\EH* (They didn't even hit the thing...)/%", "obj_town_south_strength_slash_Step_0_gml_477_0");
	c_talk_wait();
	c_sel(su);
	c_facing("r");
	c_flip("x");
	c_addxy(6, 0);
	c_customfunc(function() {
		form_line();
	});
	c_waitcustom();
}

if (con == 54 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Yeah^1, you ready^1, Noelle^1? Let's go!/%", "obj_town_south_strength_slash_Step_0_gml_504_0");
	c_talk_wait();
	c_sel(kr);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(kr_actor.x, kr_actor.y + 40, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_sel(no);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(hammer_left.x - 20, 96, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_sel(su);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(hammer_right.x + 20, 100, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_wait(20);
	c_snd_play(snd_noise);
	c_var_instance(hammer_left, "visible", false);
	c_var_instance(hammer_right, "visible", false);
	c_sel(no);
	c_sprite(spr_noelle_hammer_hold_right);
	c_sel(su);
	c_sprite(spr_susie_hammer_raise);
	c_speaker("noelle");
	c_msgsetloc(0, "\\ES* Umm^1, remember^1, Susie^1, it's all about timing.../", "obj_town_south_strength_slash_Step_0_gml_543_0");
	c_msgnextloc("\\EQ* Umm^1, I'll count down^1, ready?/", "obj_town_south_strength_slash_Step_0_gml_544_0");
	c_msgnextloc("\\ES* Three..^1. two...%%", "obj_town_south_strength_slash_Step_0_gml_545_0");
	c_talk_wait();
	c_sel(no);
	c_sprite(spr_noelle_hammer_surprise_right);
	c_emote("!", 30);
	c_sel(su);
	c_var_lerp_to("image_index", 2, 4);
	c_wait_if(su_actor, "image_index", ">=", 2);
	c_snd_play(snd_squeaky);
	c_snd_play(snd_wing);
	c_customfunc(function() {
		with (star_bell) {
			scr_lerpvar("y", ystart, y - 22, 12, 3, "out");
			scr_script_delayed(scr_lerpvar, 30, "y", y - 22, ystart, 30);
		}
	});
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Heh^1, I hit it first^1, I win./%", "obj_town_south_strength_slash_Step_0_gml_572_0");
	c_talk_wait();
	c_snd_play(snd_noise);
	c_var_instance(hammer_right, "visible", true);
	c_sel(su);
	c_facing("l");
	c_wait(15);
	c_sel(no);
	c_autowalk(0);
	c_sprite(spr_noelle_hammer_smile);
	c_speaker("noelle");
	c_msgsetloc(0, "\\ER* HAHA^1! Susie^1, we're supposed to hit them at the same time!/", "obj_town_south_strength_slash_Step_0_gml_589_0");
	c_msgnextloc("\\EO* Y'know^1, if the bell rings^1, it means.../", "obj_town_south_strength_slash_Step_0_gml_590_0");
	c_msgnextloc("\\EQ* The two of you must^1, um^1, get along really well./", "obj_town_south_strength_slash_Step_0_gml_591_0");
	c_facenext("susie", 14);
	c_msgnextloc("\\EE* Oh^1. Uhh.../%", "obj_town_south_strength_slash_Step_0_gml_593_0");
	c_talk();
	c_wait_box(1);
	c_sel(no);
	c_sprite(spr_noelle_hammer_look);
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_hammer_hold_right);
	c_sel(su);
	c_sprite(spr_susie_surprised_left_lw);
	c_wait_talk();
	c_sel(su);
	c_autodepth(0);
	c_depth(su_actor.depth - 100);
	c_autowalk(1);
	c_walkdirect_wait(250, su_actor.y - 6, 12);
	c_sprite(spr_susie_bell_raise);
	c_halt();
	c_wait(12);
	c_snd_play(snd_wing);
	c_imageindex(1);
	c_customfunc(function() {
		hit_bell();
	});
	c_sel(no);
	c_sprite(spr_noelle_hammer_surprise_right_blush);
	c_wait(30);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_walk_left_lw);
	c_imagespeed(0.2);
	c_walkdirect_wait(hammer_right.x + 20, 100, 12);
	c_halt();
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\Ev* Damn^1. The bell rung^1. Guess that means^1, we're like^1, uh...?/%", "obj_town_south_strength_slash_Step_0_gml_641_0");
	c_talk_wait();
	c_sel(no);
	c_sprite(spr_noelle_hammer_hold_right);
	c_speaker("noelle");
	c_msgsetloc(0, "\\EM* W-well^1, enough of that game for now!/%", "obj_town_south_strength_slash_Step_0_gml_649_0");
	c_talk_wait();
	c_sel(su);
	c_autodepth(1);
	c_customfunc(function() {
		form_line();
	});
	c_waitcustom();
}

if (con == 56 && !d_ex() && customcon == 1) {
	con = 57;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E2* H..^1. huh^1? Me^1? Umm..^1. sure^1, why not?/%", "obj_town_south_strength_slash_Step_0_gml_674_0");
	c_talk_wait();
	c_sel(su);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(su_actor.x, su_actor.y + 40, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_sel(no);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(hammer_left.x - 20, 96, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_sel(kr);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(hammer_right.x + 24, 106, 15);
	c_delaycmd(16, "imagespeed", 0);
	c_delaycmd(16, "imageindex", 0);
	c_wait(30);
	c_snd_play(snd_noise);
	c_var_instance(hammer_left, "visible", false);
	c_var_instance(hammer_right, "visible", false);
	c_sel(no);
	c_sprite(spr_noelle_hammer_hold_right);
	c_sel(kr);
	c_sprite(spr_kris_pick_up_left);
	c_wait(6);
	c_sprite(spr_kris_hammer_hit_left);
	c_wait(30);
	c_speaker("noelle");
	c_msgsetloc(0, "\\E3* Umm^1, remember^1, Kris^1, it's all about timing.../", "obj_town_south_strength_slash_Step_0_gml_717_0");
	c_msgnextloc("\\E8* So^1, um^1, I'll count down^1, ready?/%", "obj_town_south_strength_slash_Step_0_gml_718_0");
	c_talk_wait();
	c_customfunc(function() {
		strength_tester_active = true;
		strength_tester_countdown = true;
		alarm[0] = 15;
		scr_var_delay("hit_ready", true, 15);
	});
	c_waitcustom();
}

if (con == 57 && customcon == 1) {
	if (strength_tester_active) {
		if (hit_ready) {
			if (strength_tester_countdown_finish)
				strength_tester_timer++;

			if (strength_tester_timer >= 180 && !d_ex() && noelle_late_con == 0) {
				noelle_late_con = 1;

				with (no_actor)
					sprite_index = spr_noelle_hammer_hold_mad_right;

				scr_speaker("noelle");
				msgsetloc(0, "\\E8* Planning on swinging anytime this year^1, Kris?/", "obj_town_south_strength_slash_Step_0_gml_752_0");
				msgnextloc("\\E8* (If YOU'RE not gonna swing^1, I'M not gonna swing LONGER!)/%", "obj_town_south_strength_slash_Step_0_gml_753_0");
				d_make();
			}

			if (noelle_late_con == 1 && d_ex()) {
				if (strength_tester_timer >= 330) {
					noelle_late_con = -1;

					with (obj_writer)
						forcebutton1 = 1;
				}
			}

			if (button1_p()) {
				hit_ready = false;

				with (noelle_countdown)
					clean_up();

				with (obj_writer)
					instance_destroy();

				with (obj_dialoguer)
					instance_destroy();

				strength_tester_countdown = false;
				countdown_char_max = -1;

				if (!strength_tester_countdown_finish) {
					noelle_shock = true;
					scr_flag_set(1383, 1);
				} else if (strength_tester_timer <= 45) {
					scr_flag_set(1383, 3);
				} else {
					noelle_shock = true;
					scr_flag_set(1383, 2);
				}

				kris_hammer_raise = true;
			}
		}

		if (kris_hammer_raise) {
			kris_hammer_timer++;

			if (kris_hammer_timer == 1) {
				with (kr_actor)
					scr_lerpvar("image_index", image_index, 5, 12);

				if (noelle_shock) {
					with (no_actor) {
						sprite_index = spr_noelle_hammer_surprise_right;
						image_index = 0;
						scr_emote("!", 30);
					}
				} else {
					with (no_actor) {
						sprite_index = spr_noelle_hammer_hit_right;
						image_index = 0;
					}
				}
			}

			if (kris_hammer_timer == 27 && noelle_shock) {
				with (no_actor) {
					sprite_index = spr_noelle_hammer_hit_right;
					image_index = 0;
				}
			}

			if (kris_hammer_timer == 31) {
				snd_play(snd_squeaky);
				snd_play(snd_wing);

				with (kr_actor) {
					image_index = 6;
					scr_delay_var("image_index", 7, 6);
					scr_shakeobj();
				}

				with (no_actor) {
					image_index = 1;
					scr_delay_var("image_index", 2, 6);
					scr_shakeobj();
				}

				hit_bell();
				scr_delay_var("con", 58, 30);
			}
		}
	}
}

if (con == 58 && customcon == 1 && !d_ex()) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_sel(no);
	c_sprite(spr_noelle_hammer_hold_right);
	c_halt();
	c_sel(kr);
	c_sprite(spr_kris_hammer_hit_left);
	c_halt();
	c_wait(15);

	if (scr_flag_get(1383) == 3) {
		c_speaker("noelle");
		c_msgsetloc(0, "\\EF* Hey^1, we..^1. we actually did it^1! We won!/", "obj_town_south_strength_slash_Step_0_gml_874_0");
		c_msgnextloc("\\E3* ..^1. neither of us could ever ring the bell as kids./", "obj_town_south_strength_slash_Step_0_gml_875_0");
		c_msgnextloc("\\E4* Guess we both..^1. got stronger^1. Faha./%", "obj_town_south_strength_slash_Step_0_gml_876_0");
		c_talk_wait();
	} else {
		if (scr_flag_get(1383) == 1) {
			c_speaker("noelle");
			c_msgsetloc(0, "\\E8* Um^1, KRIS^1? I hadn't finished counting yet!/", "obj_town_south_strength_slash_Step_0_gml_884_0");
			c_msgnextloc("\\E3* I just had to try to match your timing^1, and.../", "obj_town_south_strength_slash_Step_0_gml_885_0");
		} else if (scr_flag_get(1383) == 2) {
			c_speaker("noelle");
			c_msgsetloc(0, "\\E8* Um^1, KRIS^1? What took you so long!?/", "obj_town_south_strength_slash_Step_0_gml_889_0");
			c_msgnextloc("\\E3* I just had to try to match your timing^1, and.../", "obj_town_south_strength_slash_Step_0_gml_890_0");
		}

		c_facenext("susie", 7);
		c_msgnextloc("\\E7* Woah^1! You guys did perfect!/", "obj_town_south_strength_slash_Step_0_gml_896_0");
		c_facenext("noelle", 15);
		c_msgnextloc("\\EF* H-huh...?/", "obj_town_south_strength_slash_Step_0_gml_898_0");
		c_msgnextloc("\\E8* N-no we didn't...!/%", "obj_town_south_strength_slash_Step_0_gml_899_0");
		c_talk();
		c_wait_box(3);
		c_sel(no);
		c_sprite(spr_noelle_hammer_surprise_right);
		c_wait_box(6);
		c_sel(no);
		c_sprite(spr_noelle_hammer_hold_right);
		c_wait_talk();
	}

	c_customfunc(function() {
		form_line();
	});
	c_waitcustom();
}

if (con == 60 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("noelle");
	msgsetloc(0, "\\E8* (I think we're good on the hammer game...)/%", "obj_town_south_strength_slash_Step_0_gml_929_0");
	d_make();
}

if (con == 70 && !d_ex() && global.interact == 0) {
	con = 71;
	scr_delay_var("con", 72, 15);
	global.interact = 1;
	audio_pause_sound(global.currentsong[1]);
}

if (con == 72) {
	con = 73;
	scr_delay_var("con", 74, 35);

	with (doggreater_npc)
		sprite_index = spr_npc_prisoner_dog_big_bluh;

	snd_play(snd_bluh);
}

if (con == 74) {
	con = 100;

	with (doggreater_npc)
		sprite_index = spr_npc_prisoner_dog_big;

	audio_resume_sound(global.currentsong[1]);
}

if (con == 80 && !d_ex() && global.interact == 0) {
	con = 81;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(100, cameray(), 20);
	var kr_x_pos = 276;
	var kr_y_pos = 110;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_autodepth(0);
	c_depth(kr_actor.depth - 10);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 28;
	var su_y_pos = kr_y_pos - 6;

	if (su_actor.y < su_y_pos) {
		c_sel(su);
		c_walkdirect_wait(su_actor.x, su_y_pos, 10);
	}

	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	c_wait(30);
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Nothing", "obj_town_south_strength_slash_Step_0_gml_1001_0"), stringsetloc("#Play", "obj_town_south_strength_slash_Step_0_gml_1002_0"), stringset(""), stringset("")];
	c_speaker("no_name");
	c_msgset(0, "\\C2");
	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 81 && customcon == 1 && global.choice != -1) {
	con = 90;
	customcon = 0;
	k_d(3);

	if (global.choice == 0) {
		c_waitcustom_end();

		if (scr_flag_get(1822) == 0) {
			c_speaker("susie");
			c_msgsetloc(0, "\\ED* When me and Noelle played earlier^1, she like.../", "obj_town_south_strength_slash_Step_0_gml_1031_0");
			c_msgnextloc("\\Ew* ..^1. held the hammer with me..^1. at the same time./", "obj_town_south_strength_slash_Step_0_gml_1032_0");
			c_msgnextloc("\\E0* Then we hit it with the wrong end^1, and the bell^1, just.../", "obj_town_south_strength_slash_Step_0_gml_1033_0");
			c_msgnextloc("\\E6* ..^1. kinda flew off somewhere./", "obj_town_south_strength_slash_Step_0_gml_1034_0");
			c_msgnextloc("\\ED* I asked if like..^1. that meant if we won^1, and like.../", "obj_town_south_strength_slash_Step_0_gml_1035_0");
			c_msgnextloc("\\EN* She just said..^1. it was better than winning^1. Heh./%", "obj_town_south_strength_slash_Step_0_gml_1036_0");
			c_talk_wait();
			c_customfunc(function() {
				scr_flag_set(1822, 1);
			});
		} else {
			c_speaker("susie");
			c_msgsetloc(0, "\\ED* .../%", "obj_town_south_strength_slash_Step_0_gml_1046_0");
			c_talk_wait();
		}

		c_waitcustom();
	} else {
		c_waitcustom_end();
		c_snd_play(snd_noise);
		c_var_instance(hammer_left, "visible", false);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_hammer_walk);
		c_autodepth(0);
		c_depth(kr_actor.depth - 10);
		c_wait(30);
		c_wait(6);
		c_sprite(spr_susie_hammer_hit_kris);
		c_imageindex(2);
		c_wait(30);
		c_snd_play(snd_squeaky_start);
		c_imageindex(1);
		c_wait(30);
		c_snd_play(snd_squeaky_end);
		c_imageindex(2);
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* I won./%", "obj_town_south_strength_slash_Step_0_gml_1077_0");
		c_talk_wait();
		c_snd_play(snd_noise);
		c_var_instance(hammer_left, "visible", true);
		c_sel(su);
		c_facing("u");
		c_sel(kr);
		c_autowalk(1);
		c_walkdirect(276, 116, 12);
		c_delayfacing(13, "d");
		c_wait(13);
		c_sel(su);
		c_facing("d");
		c_waitcustom();
	}
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(16);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
