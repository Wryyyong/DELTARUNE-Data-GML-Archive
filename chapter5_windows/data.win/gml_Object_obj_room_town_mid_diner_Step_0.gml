if (con < 0)
	exit;

if (con == 5 && global.interact == 0 && !d_ex()) {
	con = 6;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("(Try to#include#Noelle!)", "obj_room_town_mid_diner_slash_Step_0_gml_14_0");
	global.choicemsg[1] = stringsetloc("#Exactly", "obj_room_town_mid_diner_slash_Step_0_gml_15_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* Hey^1, Kris^1! Thanks for bringin' your friend to the diner yesterday!/", "obj_room_town_mid_diner_slash_Step_0_gml_20_0");
	scr_anyface_next("susie", "8");
	msgnextloc("\\E8* Hey^1, no problem^1. It just was like..^1. so special./", "obj_room_town_mid_diner_slash_Step_0_gml_22_0");
	scr_anyface_next("noelle", "I");
	msgnextloc("\\EI* Haha^1, special...?/", "obj_room_town_mid_diner_slash_Step_0_gml_24_0");
	scr_anyface_next("susie", "2");
	msgnextloc("\\E2* Yeah^1. Sometimes you gotta get that one on one time./", "obj_room_town_mid_diner_slash_Step_0_gml_26_0");
	msgnextloc("\\E8* Can't wait to do it again^1. Me and Kris./", "obj_room_town_mid_diner_slash_Step_0_gml_27_0");
	scr_anyface_next("noelle", "I");
	msgnextloc("\\EI* Yeah^1, haha^1! Definitely...!/", "obj_room_town_mid_diner_slash_Step_0_gml_29_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 0;
}

if (con == 6 && global.choice != -1) {
	con = 100;
	k_d(3);
	scr_flag_set(1757, global.choice + 1);

	if (global.choice == 0) {
		var small_text = stringsetloc("(Maybe it's okay if you two\nhave your own thing sometime...)", "obj_room_town_mid_diner_slash_Step_0_gml_45_0");
		var sf = {
			x: "mid",
			y: 214
		};
		scr_smallface(0, "noelle", 17, sf.x, sf.y, small_text);
		scr_speaker("susie");
		msgsetloc(0, "\\E6* Oh^1, uh^1. Yeah^1! Yeah^1, yeah./", "obj_room_town_mid_diner_slash_Step_0_gml_49_0");
		msgnextloc("\\E7* And..^1. if there's leftovers^1. Of^1, are what we eated./", "obj_room_town_mid_diner_slash_Step_0_gml_50_0");
		msgnextloc("\\E9* We would give it^1. To Noelle./", "obj_room_town_mid_diner_slash_Step_0_gml_51_0");
		scr_anyface_next("noelle", "H");
		msgnextloc("\\EH* ..^1. um^1, thanks./", "obj_room_town_mid_diner_slash_Step_0_gml_53_0");
		scr_anyface_next("susie", "7");
		msgnextloc("\\E7* And also..^1. she could be there./", "obj_room_town_mid_diner_slash_Step_0_gml_55_0");
		scr_anyface_next("noelle", "M");
		msgnextloc("\\EM* Oh^1, um^1, I can?/", "obj_room_town_mid_diner_slash_Step_0_gml_57_0");
		scr_anyface_next("susie", "7");
		msgnextloc("\\E7* Helping to make the leftovers./", "obj_room_town_mid_diner_slash_Step_0_gml_59_0");
		msgnextloc("\\EK* While me and Kris^1. Are under the table.../", "obj_room_town_mid_diner_slash_Step_0_gml_60_0");
		msgnextloc("\\E7* Begging for scraps...\\f0/%", "obj_room_town_mid_diner_slash_Step_0_gml_61_0");
		var d = d_make();
		d.side = 0;
	} else {
		var small_text = stringsetloc("(Why is she so cute like that???)", "obj_room_town_mid_diner_slash_Step_0_gml_66_0");
		var sf = {
			x: "mid",
			y: 230
		};
		scr_smallface(0, "noelle", 26, sf.x, sf.y, small_text);
		scr_speaker("noelle");
		msgsetloc(0, "\\EJ* WELL^1, Susie^1, how'd you like.../", "obj_room_town_mid_diner_slash_Step_0_gml_70_0");
		msgnextloc("\\ER* ..^1. to go to the Diner with ME^1, sometime?/", "obj_room_town_mid_diner_slash_Step_0_gml_71_0");
		scr_anyface_next("susie", "w");
		msgnextloc("\\Ew* H-huh^1? That'd be..^1. cool./", "obj_room_town_mid_diner_slash_Step_0_gml_73_0");
		msgnextloc("\\EM* ..^1. just^1, umm..^1. you think I^1, umm...?/", "obj_room_town_mid_diner_slash_Step_0_gml_74_0");
		scr_anyface_next("noelle", "L");
		msgnextloc("\\EL* ..^1. what?/", "obj_room_town_mid_diner_slash_Step_0_gml_76_0");
		scr_anyface_next("susie", "9");
		msgnextloc("\\E9* You think I could have an ice cream sundae^1? With chocolate?/", "obj_room_town_mid_diner_slash_Step_0_gml_78_0");
		scr_anyface_next("noelle", "4");
		msgnextloc("\\E4* H-huh^1? Fahahaha^1! Of course you can!/", "obj_room_town_mid_diner_slash_Step_0_gml_80_0");
		scr_anyface_next("susie", "9");
		msgnextloc("\\E9* Heheh^1. $!$$ing awesome.\\f0/%", "obj_room_town_mid_diner_slash_Step_0_gml_82_0");
		var d = d_make();
		d.side = 0;
	}
}

if (con == 8 && global.interact == 0 && !d_ex()) {
	con = 100;
	global.interact = 1;
	var additional_text = scr_flag_get(342) == 4 || scr_flag_get(430) > 0 || scr_flag_get(832) > 0;
	var sentence_end = additional_text ? "/" : "/%";
	scr_speaker("no_name");
	msgsetsubloc(0, "* Well^1, hope to see the three of you at the diner again soon!~1", sentence_end, "obj_room_town_mid_diner_slash_Step_0_gml_97_0");

	if (scr_flag_get(342) == 4) {
		scr_anyface_next("susie", "9");
		msgnextloc("\\E9* Yeah^1, for sure^1! Next time Alphys gives us chocolates./", "obj_room_town_mid_diner_slash_Step_0_gml_103_0");
		scr_anyface_next("noelle", "H");
		msgnextloc("\\EH* Huh?/", "obj_room_town_mid_diner_slash_Step_0_gml_105_0");
		scr_anyface_next("susie", "3");
		msgnextloc("\\E3* Y'know^1. To return them to the store for money./", "obj_room_town_mid_diner_slash_Step_0_gml_107_0");
		scr_anyface_next("noelle", "I");
		msgnextloc("\\EI* Oh^1, okay./%", "obj_room_town_mid_diner_slash_Step_0_gml_109_0");
	} else if (scr_flag_get(430) > 0 || scr_flag_get(832) > 0) {
		scr_anyface_next("susie", "9");
		msgnextloc("\\E9* Yeah^1, for sure^1! Next time Kris^1, uh..^1. gets more money./", "obj_room_town_mid_diner_slash_Step_0_gml_113_0");
		scr_anyface_next("noelle", "H");
		msgnextloc("\\EH* I could^1, um^1, pay.../", "obj_room_town_mid_diner_slash_Step_0_gml_115_0");
		scr_anyface_next("susie", "9");
		msgnextloc("\\E9* Hey^1! No way^1, I insist^1! It's^1, uh..^1. Kris's brother's treat./%", "obj_room_town_mid_diner_slash_Step_0_gml_117_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 10 && global.interact == 0 && !d_ex()) {
	con = 11;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Buy", "obj_room_town_mid_diner_slash_Step_0_gml_132_0");
	global.choicemsg[1] = stringsetloc("Do not", "obj_room_town_mid_diner_slash_Step_0_gml_133_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* Kris and Noelle^1! Funny seeing you together..^1. Fancy a treat?/", "obj_room_town_mid_diner_slash_Step_0_gml_138_0");
	msgnextloc("* Rolled up mega cinnamon bunnies^1! 1 for only $13!/", "obj_room_town_mid_diner_slash_Step_0_gml_139_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 0;
}

if (con == 11 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		con = 12;
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* You only did ever buy from the ice cream stand..^1. oh well!/%", "obj_room_town_mid_diner_slash_Step_0_gml_157_0");
		var d = d_make();
		d.side = 0;
	}
}

if (con == 12 && !d_ex()) {
	con = 90;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 580;
	var kr_y_pos = 130;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 2);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 26;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 2);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = kr_x_pos - 50;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 2);
	c_sel(no);

	if (no_actor.y < 120)
		c_walkdirect_wait(no_actor.x, 120, 16);

	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(no_walktime + 1);
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_head_down_right_more);
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_neutral);
	c_speaker("susie");
	c_msgsetloc(0, "\\E5* (What^1? 13 light dollars is crazy...!)/", "obj_room_town_mid_diner_slash_Step_0_gml_206_0");
	c_facenext("noelle", "3");
	c_msgnextloc("\\E3* (N-no^1, it's fine^1! Look^1, I've got it!)/%", "obj_room_town_mid_diner_slash_Step_0_gml_208_0");
	c_talk();
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_smile);
	c_sel(su);
	c_sprite(spr_susie_head_down_left_more);
	c_wait_talk();
	c_sel(su);
	c_facing("u");
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect(su_x_pos, su_y_pos + 10, 8);
	c_delaycmd(13, "imagespeed", 0);
	c_sel(no);
	c_autodepth(0);
	c_depth(98230);
	c_facing("u");
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect_wait(545, 116, 12);
	c_halt();
	c_speaker("susie");
	c_msgsetloc(0, "\\EZ* (Noelle^1, what are you doing?)/", "obj_room_town_mid_diner_slash_Step_0_gml_238_0");
	c_msgnextloc("\\EN* (They always toss the leftovers later^1, and then...)/", "obj_room_town_mid_diner_slash_Step_0_gml_239_0");
	c_facenext("noelle", "7");
	c_msgnextloc("\\E7* (Huh^1? Susie^1, you...)/%", "obj_room_town_mid_diner_slash_Step_0_gml_241_0");
	c_talk();
	c_wait_box(1);
	c_sel(no);
	c_sprite(spr_noelle_before_lift_look);
	c_wait_talk();
	c_sel(no);
	c_sprite(spr_noelle_ice_cream_take);
	c_halt();
	c_snd_play(snd_noise);
	c_wait(4);
	c_imageindex(1);
	c_wait(4);
	c_facing("d");
	c_wait(15);
	c_imagespeed(0.2);
	c_walkdirect_wait(no_x_pos, no_y_pos + 10, 12);
	c_halt();
	c_sprite(spr_noelle_bun_give);
	c_sel(su);
	c_sprite(spr_susie_surprised_left_lw);
	c_speaker("noelle");
	c_msgsetloc(0, "\\E4* Susie..^1. here^1. Why don't you try it warm?/", "obj_room_town_mid_diner_slash_Step_0_gml_268_0");
	c_facenext("susie", "M");
	c_msgnextloc("\\EM* ..^1. if you already bought it./%", "obj_room_town_mid_diner_slash_Step_0_gml_270_0");
	c_talk();
	c_wait_box(2);
	c_sel(su);
	c_sprite(spr_susie_walk_left_lw_blush);
	c_wait_talk();
	c_sel(no);
	c_imageindex(1);
	c_wait(4);
	c_snd_play(snd_bump);
	c_sel(su);
	c_sprite(spr_susie_bun_eat_left);
	c_halt();
	c_sel(no);
	c_facing("r");
	c_halt();
	c_autowalk(1);
	c_wait(15);
	c_sel(su);
	c_lerp_var_instance(su_actor, "image_index", 0, 4, 12);
	c_wait_if(su_actor, "image_index", ">=", 2);
	c_snd_play(snd_swallow);
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_surprised_left_lw);
	c_halt();
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Damn^1, that's actually really good fresh!/", "obj_room_town_mid_diner_slash_Step_0_gml_305_0");
	c_msgnextloc("\\ED* ..^1. I.../", "obj_room_town_mid_diner_slash_Step_0_gml_306_0");
	c_msgnextloc("\\EN* I'm gonna pay you back later^1, okay^1? Promise./", "obj_room_town_mid_diner_slash_Step_0_gml_307_0");
	c_facenext("noelle", "Q");
	c_msgnextloc("\\EQ* (It's worth just seeing her smile...)/%", "obj_room_town_mid_diner_slash_Step_0_gml_309_0");
	c_talk();
	c_wait_box(1);
	c_sel(su);
	c_sprite(spr_susie_walk_left_lw_blush);
	c_wait_box(2);
	c_sel(su);
	c_facing("u");
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_neutral);
	c_wait_box(4);
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_smile);
	c_wait_talk();
	c_sel(no);
	c_delayfacing(6, "r");
	c_sel(su);
	c_delayfacing(6, "r");
	c_sel(kr);
	c_walkdirect_wait(kr_x_pos, kr_y_pos + 10, 12);
	c_customfunc(function() {
		scr_flag_set(1757, 4);
	});
	c_waitcustom();
}

if (con == 15 && global.interact == 0 && !d_ex()) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Should I tell her before we toss the leftovers...?)/%", "obj_room_town_mid_diner_slash_Step_0_gml_351_0");
	var d = d_make();
	d.side = 0;
}

if (con == 18 && global.interact == 0 && !d_ex()) {
	con = 100;
	global.interact = 1;
	var small_text = stringsetloc("Marjarin. Whatever.", "obj_room_town_mid_diner_slash_Step_0_gml_363_0");
	var sf = {
		x: "mid",
		y: 240
	};
	scr_smallface(0, "susie", 10, sf.x, sf.y, small_text);
	scr_speaker("susie");
	msgsetloc(0, "\\E7* Oh hell^1. Kris^1, You're not gonna believe THIS./", "obj_room_town_mid_diner_slash_Step_0_gml_367_0");
	msgnextloc("\\E2* Free rolls. AND honey packets. AND butter.\\f0/", "obj_room_town_mid_diner_slash_Step_0_gml_368_0");
	msgnextloc("\\E9* That's like^1, basically^1, a good sandwich./%", "obj_room_town_mid_diner_slash_Step_0_gml_369_0");
	d_make();
}

if (con == 19 && global.interact == 0 && !d_ex()) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E9* Ketchup...^1? Salt...^1? Water...^1? That's free tomato soup./", "obj_room_town_mid_diner_slash_Step_0_gml_380_0");
	msgnextloc("\\E2* We're living in lucksurey^1. Bone appa teeth^1. Right?/%", "obj_room_town_mid_diner_slash_Step_0_gml_381_0");
	d_make();
}

if (con == 20 && global.interact == 0 && !d_ex()) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (My sister would never admit it^1, but my cooking is better...)/%", "obj_room_town_mid_diner_slash_Step_0_gml_393_0");
	var d = d_make();
	d.side = 0;
}

if (con == 30 && global.interact == 0 && !d_ex()) {
	con = 31;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* .../", "obj_room_town_mid_diner_slash_Step_0_gml_406_0");
	scr_anyface_next("susie", 2);
	msgnextloc("\\E2* ..^1. hey^1, me and Kris are nice^1. Don't be scared./", "obj_room_town_mid_diner_slash_Step_0_gml_408_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("* ..^1. what about the deer lady?/", "obj_room_town_mid_diner_slash_Step_0_gml_410_0");
	scr_anyface_next("susie", "Y");
	msgnextloc("\\EY* Her^1? Yeah^1, she chews rabbits' ears off./%", "obj_room_town_mid_diner_slash_Step_0_gml_412_0");
	var d = d_make();
	d.side = 0;
}

if (con == 31 && !d_ex()) {
	con = 32;
	alarm[0] = 30;
	snd_play(snd_escaped);

	with (child_npc)
		scr_lerpvar("y", ystart, ystart + 10, 8, 3, "out");
}

if (con == 33 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1351) == 0)
		scr_flag_set(1351, 1);

	with (child_npc)
		instance_destroy();

	with (child_readable)
		instance_destroy();

	scr_speaker("noelle");
	msgsetloc(0, "\\EE* Susie!!!/%", "obj_room_town_mid_diner_slash_Step_0_gml_443_0");
	var d = d_make();
	d.side = 0;
}

if (con == 40 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1350) == 0)
		scr_flag_set(1350, 1);

	scr_speaker("no_name");
	msgsetloc(0, "* Does my best!!^1! Does my very best...!!!/", "obj_room_town_mid_diner_slash_Step_0_gml_460_0");
	msgnextloc("* (..^1. appears to be full of chili)/%", "obj_room_town_mid_diner_slash_Step_0_gml_461_0");
	var d = d_make();
	d.side = 0;
}

if (con == 45 && !d_ex()) {
	con = 100;
	scr_speaker("no_name");
	msgsetloc(0, "* (..^1. appears to be full of chili)/", "obj_room_town_mid_diner_slash_Step_0_gml_473_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* Damn that seems like a cool job/%", "obj_room_town_mid_diner_slash_Step_0_gml_475_0");
	var d = d_make();
	d.side = 0;
}

if (con == 50 && !d_ex()) {
	con = 100;
	scr_speaker("no_name");
	msgsetloc(0, "* I lost^1. I'm losing my inhibitions./", "obj_room_town_mid_diner_slash_Step_0_gml_487_0");
	msgnextloc("* Will I..^1. ever be able to come back from this?/", "obj_room_town_mid_diner_slash_Step_0_gml_488_0");
	msgnextloc("* Am I changing..^1. permanently?/%", "obj_room_town_mid_diner_slash_Step_0_gml_489_0");
	var d = d_make();
	d.side = 0;
}

if (con == 60 && !d_ex()) {
	con = 100;
	scr_speaker("no_name");
	msgsetloc(0, "* The ground is a Festival of water!/%", "obj_room_town_mid_diner_slash_Step_0_gml_501_0");
	var d = d_make();
	d.side = 0;
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 12);
	c_wait(15);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	npc_animate = false;
	global.interact = 0;

	with (qc_npc) {
		image_speed = 0;
		image_index = 0;
	}

	with (inn_npc) {
		image_speed = 0;
		image_index = 0;
	}

	with (vulkin_npc) {
		image_speed = 0;
		image_index = 0;
	}
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (global.typer == 5) {
			if (obj_writer.halt >= 1) {
				with (npc_animate_target) {
					image_speed = 0;
					image_index = 0;
				}
			} else {
				with (npc_animate_target)
					image_speed = 0.2;
			}
		} else {
			with (npc_animate_target) {
				image_speed = 0;
				image_index = 0;
			}
		}
	}
}
