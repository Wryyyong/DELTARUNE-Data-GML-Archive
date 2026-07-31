if (crowd_bounce) {
	crown_bounce_timer++;

	for (var i = 0; i < array_length(npc_crowd); i++)
		npc_crowd[i].y = npc_crowd[i].ystart + sin((crown_bounce_timer / 14) * (i + 4));
}

if (crowd_bounce_stop) {
	crowd_bounce_stop = false;
	crowd_bounce = false;

	for (var i = 0; i < array_length(npc_crowd); i++)
		scr_lerpvar_instance(npc_crowd[i], "y", npc_crowd[i].y, npc_crowd[i].ystart, 12);
}

if (con < 0)
	exit;

if (con == 0) {
	var triggered = false;

	with (obj_trigger) {
		if (place_meeting(x, y, obj_mainchara))
			triggered = true;
	}

	if (triggered)
		con = 1;
}

if (con == 1 && !d_ex() && global.interact == 0) {
	con = 5;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_mus2("volume", 0, 30);
	c_pannable(1);
	c_pan(160, 100, 60);
	var kr_x_pos = 350;
	var kr_y_pos = 380;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos + 25;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = kr_x_pos + 52;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 4);
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(no_walktime + 1);
	c_wait(60);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\ET* W-w-w-welcome^1, l-ladies and gentlemen!/", "obj_noellehouse_festival_slash_Step_0_gml_89_0");
	c_msgnextloc("\\ES* I admit^1, I may..^1. have a bit of stage fright^1, but.../", "obj_noellehouse_festival_slash_Step_0_gml_90_0");
	c_msgnextloc("\\ET* Today^1, I've got the courage..^1. to overcome it!/", "obj_noellehouse_festival_slash_Step_0_gml_91_0");
	c_msgnextloc("\\ES* Today^1, SOMEONE SPECIAL..^1. is coming to perform with me!/", "obj_noellehouse_festival_slash_Step_0_gml_92_0");
	c_msgnextloc("\\ET* ..^1. that's right^1, any moment now..^1. my GIRLFRIEND!!!/", "obj_noellehouse_festival_slash_Step_0_gml_93_0");
	c_msgnextloc("\\ES* She's..^1. she's about to show her beautiful face^1, and.../%", "obj_noellehouse_festival_slash_Step_0_gml_94_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 1);
	c_customfunc(function() {
		murmur_sound = snd_loop(snd_crowd_murmur);
	});
	c_pan(201, 240, 30);
	c_wait(30);
	c_customfunc(function() {
		event_started = true;
		show_talk_prompt(bratty_marker);
		show_talk_prompt(nicecream_marker, -10, 6);
		show_talk_prompt(catty_marker);
	});
	c_wait(15);
	c_waitcustom();
}

if (con == 5 && !d_ex() && customcon == 1) {
	con = -1;
	milk_marker.x = 877;
	milk_marker.y = 376;
	milk_block = instance_create(milk_marker.x, milk_marker.y, obj_solidblockLight);

	with (milk_block)
		image_yscale = 4;

	regain_control();
}

if (con == 10 && customcon == 1 && !d_ex()) {
	con = 11;
	remove_talk_prompts();
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Your fault#you go up", "obj_noellehouse_festival_slash_Step_0_gml_153_0");
	global.choicemsg[1] = stringsetloc("#Someone else#can go", "obj_noellehouse_festival_slash_Step_0_gml_154_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("bratty");
	msgsetloc(0, "\\E3* Man^1, this whole fake girlfriend thing.../", "obj_noellehouse_festival_slash_Step_0_gml_159_0");
	msgnextloc("\\E6* Krissy^1, I thought it was like^1, SO funny at first?/", "obj_noellehouse_festival_slash_Step_0_gml_160_0");
	msgnextloc("\\E3* But^1, 'cause I was like^1, doing it over the phone.../", "obj_noellehouse_festival_slash_Step_0_gml_161_0");
	msgnextloc("\\E8* Guess I couldn't see^1, like^1, how serious he was taking it./", "obj_noellehouse_festival_slash_Step_0_gml_162_0");
	msgnextloc("\\E3* Like^1, THIS^1? Is literally actually killing me with cringe./", "obj_noellehouse_festival_slash_Step_0_gml_163_0");
	msgnextloc("\\E6* Oh God^1. Someone needs to like^1, literally stop him right now./", "obj_noellehouse_festival_slash_Step_0_gml_164_0");
	msgnext("\\C2");
	d_make();
}

if (con == 11 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		con = 50;
	} else if (global.choice == 1) {
		scr_speaker("bratty");
		msgsetloc(0, "\\E6* Yeah^1, like^1, not my problem^1, right?/", "obj_noellehouse_festival_slash_Step_0_gml_181_0");
		msgnextloc("\\E3* Like^1, sorry you ogled me^1, dude!/", "obj_noellehouse_festival_slash_Step_0_gml_182_0");
		msgnextloc("\\E8* Sorry you like^1, uh^1, fell in love with me^1, dude./%", "obj_noellehouse_festival_slash_Step_0_gml_183_0");
		d_make();
	}
}

if (con == 20 && customcon == 1 && !d_ex()) {
	con = 21;
	remove_talk_prompts();
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#You should#go to him", "obj_noellehouse_festival_slash_Step_0_gml_200_0");
	global.choicemsg[1] = stringsetloc("#You shouldn't#go", "obj_noellehouse_festival_slash_Step_0_gml_201_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* Since yesterday^1, I've..^1. been the one sending him texts./", "obj_noellehouse_festival_slash_Step_0_gml_206_0");
	msgnextloc("* Pretending to be his ..^1. \"girlfriend.\"/", "obj_noellehouse_festival_slash_Step_0_gml_207_0");
	msgnextloc("* ..^1. I just wanted to see him smile^1! To give him..^1. some hope./", "obj_noellehouse_festival_slash_Step_0_gml_208_0");
	msgnextloc("* Bratty..^1. she was lying to me^1. That it would make him happy./", "obj_noellehouse_festival_slash_Step_0_gml_209_0");
	msgnextloc("* ..^1. I guess I was lying to myself too^1, believing it.../", "obj_noellehouse_festival_slash_Step_0_gml_210_0");
	msgnextloc("* ..^1. what do I do now?/", "obj_noellehouse_festival_slash_Step_0_gml_211_0");
	msgnextloc("* If I tell him \"Pizzarina\" was me.../", "obj_noellehouse_festival_slash_Step_0_gml_212_0");
	msgnextloc("* ..^1. won't that just make everything even worse...?/", "obj_noellehouse_festival_slash_Step_0_gml_213_0");
	msgnext("\\C2");
	d_make();
}

if (con == 21 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		con = 52;

		if (scr_flag_get(1403) == 0)
			scr_flag_set(1403, 2);

		with (nicecream_marker)
			sprite_index = spr_nicecream_down_face_up_sad;

		scr_speaker("no_name");
		msgsetloc(0, "* ..^1. yeah^1. Even if it makes him hate me.../", "obj_noellehouse_festival_slash_Step_0_gml_238_0");
		msgnextloc("* I have to.../%", "obj_noellehouse_festival_slash_Step_0_gml_239_0");
	} else if (global.choice == 1) {
		scr_speaker("no_name");
		msgsetloc(0, "* ..^1. you're right^1. Even if he's suffering now.../", "obj_noellehouse_festival_slash_Step_0_gml_243_0");
		msgnextloc("* Learning the truth in front of everybody else.../", "obj_noellehouse_festival_slash_Step_0_gml_244_0");
		msgnextloc("* Might just make everything worse.../%", "obj_noellehouse_festival_slash_Step_0_gml_245_0");
	}

	d_make();
}

if (con == 30 && customcon == 1 && !d_ex()) {
	con = 31;
	remove_talk_prompts();
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#You should#go", "obj_noellehouse_festival_slash_Step_0_gml_263_0");
	global.choicemsg[1] = stringsetloc("#You shouldn't#go", "obj_noellehouse_festival_slash_Step_0_gml_264_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("catty");
	msgsetloc(0, "\\E5* OMG^1, like^1, talk about second-paw embarrassment!/", "obj_noellehouse_festival_slash_Step_0_gml_269_0");
	msgnextloc("\\E3* OMG^1, this is like NEVER LEAVE THE HOUSE AGAIN level pathetic!/", "obj_noellehouse_festival_slash_Step_0_gml_270_0");
	msgnextloc("\\E2* It's like^1, kinda cute!/", "obj_noellehouse_festival_slash_Step_0_gml_271_0");
	msgnextloc("\\E6* Y'know^1, like^1, a dying mouse^1? Umm..^1. I could like^1, save him./", "obj_noellehouse_festival_slash_Step_0_gml_272_0");
	msgnext("\\C2");
	d_make();
}

if (con == 31 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		con = 54;
		scr_speaker("catty");
		msgsetloc(0, "\\E3* Yeah^1, OMG!!^1! I can like^1, totally save the day!!/", "obj_noellehouse_festival_slash_Step_0_gml_288_0");
		msgnextloc("\\E2* OMG^1! \"Catty saves the day!\" SO cool!/", "obj_noellehouse_festival_slash_Step_0_gml_289_0");
		msgnextloc("\\E4* Kris OMG hold my spot!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_290_0");
	} else if (global.choice == 1) {
		scr_speaker("catty");
		msgsetloc(0, "\\E5* You're right^1. OMG^1, if I went^1, I would probably^1, like.../", "obj_noellehouse_festival_slash_Step_0_gml_294_0");
		msgnextloc("\\E2* Give him the girl version of toxoplasmosis^1. Lol!/%", "obj_noellehouse_festival_slash_Step_0_gml_295_0");
	}

	d_make();
}

if (con == 50 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	global.interact = 1;
	br = actor_count + 1;
	br_actor = instance_create(bratty_marker.x, bratty_marker.y, obj_actor);
	scr_actor_setup(br, br_actor, "bratty");
	br_actor.sprite_index = bratty_marker.sprite_index;
	bratty_marker.visible = 0;
	c_waitcustom_end();
	c_customfunc(function() {
		snd_volume(murmur_sound, 0, 30);
	});
	c_sel(br);
	c_sprite(spr_bratty_shocked);
	c_shakeobj();
	c_speaker("bratty");
	c_msgsetloc(0, "\\E3* Like^1, ME^1? ME???/%", "obj_noellehouse_festival_slash_Step_0_gml_328_0");
	c_talk_wait();
	c_wait(30);
	c_sel(br);
	c_sprite(spr_bratty_disappointed);
	c_wait(15);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E8* ..^1. I guess you're right^1. Maybe I did^1, like^1, go too far./", "obj_noellehouse_festival_slash_Step_0_gml_338_0");
	c_msgnextloc("\\E9* But like^1, if I like^1, go up there.../", "obj_noellehouse_festival_slash_Step_0_gml_339_0");
	c_msgnextloc("\\E7* People would like^1, see us together or something.../%", "obj_noellehouse_festival_slash_Step_0_gml_340_0");
	c_talk();
	c_wait_box(1);
	c_sel(br);
	c_sprite(spr_bratty_walk_up);
	c_wait_talk();
	c_wait(60);
	c_sel(br);
	c_sprite(spr_bratty_disappointed);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E8* .../", "obj_noellehouse_festival_slash_Step_0_gml_355_0");
	c_msgnextloc("\\E7* Okay^1, I'll just like^1. God./", "obj_noellehouse_festival_slash_Step_0_gml_356_0");
	c_msgnextloc("\\E9* Lie and say I'm my own twin sister or something?/", "obj_noellehouse_festival_slash_Step_0_gml_357_0");
	c_msgnextloc("\\E6* Then fake my death later./", "obj_noellehouse_festival_slash_Step_0_gml_358_0");
	c_msgnextloc("\\E9* God^1. Okay^1, like^1, here I go./%", "obj_noellehouse_festival_slash_Step_0_gml_359_0");
	c_talk_wait();
	c_pannable(1);
	c_pan(160, 100, 30);
	c_wait(45);
	c_sel(br);
	c_setxy(303, br_actor.y);
	c_customfunc(function() {
		part_crowd();

		with (bratty_marker)
			instance_destroy();
	});
	c_sel(br);
	c_autowalk(0);
	c_autodepth(0);
	c_sprite(spr_bratty_walk_up);
	c_imagespeed(0.2);
	c_depth(stage_cover_marker.depth + 1);
	c_walkdirect_wait(303, 243, 30);
	c_walkdirect_wait(316, 243, 8);
	c_sprite(spr_bratty_ukelele_strum);
	c_halt();
	c_wait(60);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E7* Umm..^1. hi.../%", "obj_noellehouse_festival_slash_Step_0_gml_392_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 2);
	c_wait(60);
	c_var_instance(burgerpants_marker, "current_state", 3);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EG* Girlfriend./%", "obj_noellehouse_festival_slash_Step_0_gml_402_0");
	c_talk_wait();
	c_sel(br);
	c_sprite(spr_bratty_ukelele_shocked);
	c_shakeobj();
	c_emote("!", 30);
	c_wait(30);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E9* Umm^1, like^1, actually^1, I...%%", "obj_noellehouse_festival_slash_Step_0_gml_413_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 4);
	c_sel(br);
	c_sprite(spr_bratty_sweat);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EU* EVERYONE^1, THIS IS MY GIRLFRIEND!/", "obj_noellehouse_festival_slash_Step_0_gml_422_0");
	c_msgnextloc("\\EC* PIZZARINA!!!/", "obj_noellehouse_festival_slash_Step_0_gml_423_0");
	c_facenext("bratty", "7");
	c_msgnextloc("\\E7* W-wait---%%", "obj_noellehouse_festival_slash_Step_0_gml_425_0");
	c_talk_wait();
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EU* AND THE FIRES OF OUR PASSION.../", "obj_noellehouse_festival_slash_Step_0_gml_430_0");
	c_msgnextloc("\\ER* ARE GONNA BURN YOU INTO STUFFED CRUST (TM)!!!/", "obj_noellehouse_festival_slash_Step_0_gml_431_0");
	c_msgnextloc("\\EU* C'MON^1, RINA^1! JUST LIKE WE PRACTICED!^1! LET'S GO!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_432_0");
	c_talk();
	c_wait_box(2);
	c_var_instance(burgerpants_marker, "pause_anim", true);
	c_wait_talk();
	c_wait(30);
	c_snd_play(snd_susie_strum_04);
	c_var_instance(burgerpants_marker, "current_state", 5);
	c_sel(br);
	c_sprite(spr_bratty_ukelele_strum);
	c_var_lerp_to("image_index", 3, 12);
	c_wait(60);
	c_snd_play(snd_applause);
	c_var_instance(id, "crowd_bounce", true);
	c_wait(60);
	c_var_instance(id, "crowd_bounce_stop", true);
	c_snd_play(snd_wing);
	c_var_lerp_to_instance(stage_cover_marker, "image_index", 16, 6, 3, "out");
	c_wait(6);
	c_snd_play(snd_locker);
	c_shake();
	c_customfunc(function() {
		burgerpants_marker.x = 290;
		burgerpants_marker.y = 370;
		burgerpants_marker.depth = 95820;

		with (obj_npc_facing) {
			facing = 0;
			dfacing = 0;
		}

		nicecream_marker.sprite_index = spr_npc_nicecream;
		nicecream_marker.x = 500;
		nicecream_marker.y = 328;

		with (nicecream_marker)
			scr_depth();

		catty_marker.x = 528;
		catty_marker.y = 342;

		with (catty_marker)
			scr_depth();

		lose_control();
	});
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_sel(br);
	c_autodepth(1);
	c_sprite(spr_bratty_disappointed);
	c_setxy(330, 365);
	c_sel(kr);
	c_setxy(350, 510);
	c_facing("l");
	c_sel(su);
	c_setxy(372, 504);
	c_facing("l");
	c_sel(no);
	c_setxy(402, 501);
	c_facing("l");
	c_wait(30);
	c_customfunc(function() {
		close_crowd();
	});
	c_wait(60);
	c_pan(160, 240, 30);
	c_wait(45);
	c_msgside("top");
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EG* Girlfriend./", "obj_noellehouse_festival_slash_Step_0_gml_530_0");
	c_facenext("bratty", "7");
	c_msgnextloc("\\E7* Um^1, like.../", "obj_noellehouse_festival_slash_Step_0_gml_532_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* Girlfriend./", "obj_noellehouse_festival_slash_Step_0_gml_534_0");
	c_facenext("bratty", "9");
	c_msgnextloc("\\E9* I...%%", "obj_noellehouse_festival_slash_Step_0_gml_536_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 7);
	c_sel(br);
	c_sprite(spr_bratty_shocked);
	c_shakeobj();
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EU* YOU'RE MY GIRLFRIEND LET'S GO!!!!!!!/", "obj_noellehouse_festival_slash_Step_0_gml_546_0");
	c_facenext("bratty", "8");
	c_msgnextloc("\\E8* Can I^1, like^1, say something for a sec?/%", "obj_noellehouse_festival_slash_Step_0_gml_548_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "pause_anim", true);
	c_wait(30);
	c_var_instance(burgerpants_marker, "current_state", 8);
	c_wait(30);
	c_var_instance(burgerpants_marker, "anim_index", 1);
	c_customfunc(function() {
		bratty_track[0] = snd_init("bratty_confession.ogg");
		bratty_track[1] = mus_loop_ext(bratty_track[0], 1, 1);
		mus_volume(bratty_track[1], 0, 0);
		mus_volume(bratty_track[1], 0.7, 30);
	});
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EL* I..^1. I know^1. I know what you want to say./", "obj_noellehouse_festival_slash_Step_0_gml_572_0");
	c_msgnextloc("\\EN* I'm not..^1. exactly what you imagined^1, right?/%", "obj_noellehouse_festival_slash_Step_0_gml_573_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 9);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\ET* Look^1, I admit it^1! The pictures I sent you^1, I.../", "obj_noellehouse_festival_slash_Step_0_gml_580_0");
	c_msgnextloc("\\ES* I shrunk 'em down to pixels so you wouldn't see the real me!/%", "obj_noellehouse_festival_slash_Step_0_gml_581_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 8);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\ET* But you^1? Pizzarina^1, you're.../", "obj_noellehouse_festival_slash_Step_0_gml_588_0");
	c_msgnextloc("\\ER* You're every bit as sweet and kind as I could've hoped./", "obj_noellehouse_festival_slash_Step_0_gml_589_0");
	c_facenext("bratty", "9");
	c_msgnextloc("\\E9* Huh^1? Didn't you only like me 'cause of my..^1. hot pics?/%", "obj_noellehouse_festival_slash_Step_0_gml_591_0");
	c_talk();
	c_wait_box(1);
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_wait_box(3);
	c_var_instance(burgerpants_marker, "anim_index", 1);
	c_sel(br);
	c_sprite(spr_bratty_disappointed);
	c_wait_talk();
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\E3* Rina^1, I've managed to download hot pics online./%", "obj_noellehouse_festival_slash_Step_0_gml_608_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EC* But I've never managed to download a loving girlfriend./", "obj_noellehouse_festival_slash_Step_0_gml_615_0");
	c_msgnextloc("\\ES* As I talked to \"YOU\"^1, talked to the \"WOMAN\".../", "obj_noellehouse_festival_slash_Step_0_gml_616_0");
	c_msgnextloc("\\ET* Your kindness..^1. your humor..^1. your texts.../", "obj_noellehouse_festival_slash_Step_0_gml_617_0");
	c_msgnextloc("\\EC* They made me realize^1, you're so much MORE than your bikini!/", "obj_noellehouse_festival_slash_Step_0_gml_618_0");
	c_msgnextloc("\\ER* You're just..^1. an amazing person^1. With a pizza themed name./%", "obj_noellehouse_festival_slash_Step_0_gml_619_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 7);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\ET* And I..^1. I wanna be the same to you^1, too!/", "obj_noellehouse_festival_slash_Step_0_gml_626_0");
	c_facenext("bratty", "8");
	c_msgnextloc("\\E8* Okay^1, but like.../", "obj_noellehouse_festival_slash_Step_0_gml_628_0");
	c_facenext("burgerpants", "E");
	c_msgnextloc("\\EE* Oh^1, I forgot^1. My..^1. my gift!!/", "obj_noellehouse_festival_slash_Step_0_gml_630_0");
	c_msgnextloc("\\ET* Look^1, I..^1. I spent my whole paycheck on this.../%", "obj_noellehouse_festival_slash_Step_0_gml_631_0");
	c_talk();
	c_wait_box(4);
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_wait_talk();
	c_snd_play(snd_wing);
	c_var_instance(burgerpants_marker, "current_sprite_index", spr_burgerpants_card);
	c_var_instance(burgerpants_marker, "anim_index", 0);
	c_wait(8);
	c_var_instance(burgerpants_marker, "anim_index", 1);
	c_wait(30);
	c_var_instance(burgerpants_marker, "anim_index", 0);
	c_snd_play(snd_item);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E9* An ICE-E's PEZZA's..^1. \"Lover's Card\"?/%", "obj_noellehouse_festival_slash_Step_0_gml_650_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EC* Yes^1! As long as we're dating.../", "obj_noellehouse_festival_slash_Step_0_gml_657_0");
	c_msgnextloc("\\EU* We can get 1 large heart-shaped pizza 3 times a week!/", "obj_noellehouse_festival_slash_Step_0_gml_658_0");
	c_facenext("bratty", "A");
	c_msgnextloc("\\EA* Huh..^1. that's cool./", "obj_noellehouse_festival_slash_Step_0_gml_660_0");
	c_msgnextloc("\\E9* ..^1. and it only works if we're like^1, dating?/", "obj_noellehouse_festival_slash_Step_0_gml_661_0");
	c_facenext("burgerpants", "S");
	c_msgnextloc("\\ES* Yeah./", "obj_noellehouse_festival_slash_Step_0_gml_663_0");
	c_msgnextloc("\\ET* They check./", "obj_noellehouse_festival_slash_Step_0_gml_664_0");
	c_facenext("bratty", "A");
	c_msgnextloc("\\EA* ..^1. huh^1, that's cool./%", "obj_noellehouse_festival_slash_Step_0_gml_666_0");
	c_talk();
	c_wait_box(3);
	c_sel(br);
	c_sprite(spr_npc_bratty);
	c_wait_box(4);
	c_sel(br);
	c_sprite(spr_bratty_disappointed);
	c_wait_box(9);
	c_sel(br);
	c_sprite(spr_npc_bratty);
	c_wait_talk();
	c_var_instance(burgerpants_marker, "current_state", 8);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EC* So^1, wanna see the rest of the Festival?/", "obj_noellehouse_festival_slash_Step_0_gml_686_0");
	c_msgnextloc("\\ET* Maybe..^1. ride on the^1, uh^1, haha..^1. Ferris Wheel...?/", "obj_noellehouse_festival_slash_Step_0_gml_687_0");
	c_facenext("bratty", "A");
	c_msgnextloc("\\EA* ..^1. yeah^1. You know what^1, sure./%", "obj_noellehouse_festival_slash_Step_0_gml_689_0");
	c_talk();
	c_wait_box(3);
	c_var_instance(burgerpants_marker, "anim_index", 1);
	c_wait_talk();
	c_var_instance(burgerpants_marker, "current_sprite_index", spr_burgerpants_nervous_smile);
	c_var_lerp_to_instance(burgerpants_marker, "x", 545, 50);
	c_wait(10);
	c_customfunc(function() {
		mus_volume(bratty_track[1], 0, 30);
	});
	c_sel(br);
	c_autodepth(95820);
	c_sprite(spr_bratty_burgerpants_skip);
	c_snd_play(snd_bump);
	c_var_instance(burgerpants_marker, "visible", false);
	c_imagespeed(0.2);
	c_var_lerp_to_instance(br_actor, "x", 565, 60);
	c_wait(75);
	c_customfunc(function() {
		if (scr_flag_get(1403) == 0)
			scr_flag_set(1403, 1);

		snd_free(bratty_track[0]);
	});
	c_waitcustom();
}

if (con == 52 && !d_ex() && customcon == 1) {
	con = 95;
	customcon = 0;
	global.interact = 1;
	ni = actor_count + 1;
	ni_actor = instance_create(310, 370, obj_actor);
	scr_actor_setup(ni, ni_actor, "nicecream");
	ni_actor.sprite_index = nicecream_marker.sprite_index;
	ni_actor.visible = 0;

	with (snail_marker)
		instance_destroy();

	with (snail_collider)
		instance_destroy();

	c_waitcustom_end();
	c_customfunc(function() {
		snd_volume(murmur_sound, 0, 30);
	});
	c_pannable(1);
	c_pan(160, 96, 30);
	c_wait(45);
	c_customfunc(function() {
		part_crowd();

		with (nicecream_marker)
			visible = 0;
	});
	c_sel(ni);
	c_visible(1);
	c_autowalk(0);
	c_autodepth(0);
	c_depth(stage_cover_marker.depth + 1);
	c_sprite(spr_nicecream_walk_up);
	c_imagespeed(0.2);
	c_walkdirect_wait(310, 237, 30);
	c_walkdirect_wait(326, 237, 8);
	c_sprite(spr_nicecream_down);
	c_halt();
	c_wait(60);
	c_var_instance(burgerpants_marker, "current_state", 2);
	c_wait(30);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\ES* Ice cream guy...^1? From work...^1? Why..^1. are you here...?/%", "obj_noellehouse_festival_slash_Step_0_gml_787_0");
	c_talk_wait();
	c_wait(30);
	c_speaker("no_name");
	c_msgsetloc(0, "* Um^1, I'm sorry^1, I.../", "obj_noellehouse_festival_slash_Step_0_gml_794_0");
	c_msgnextloc("* Pizzarina was busy!/", "obj_noellehouse_festival_slash_Step_0_gml_795_0");
	c_msgnextloc("* She was busy^1, but..^1. she..^1. gave me the music!/%", "obj_noellehouse_festival_slash_Step_0_gml_796_0");
	c_talk();
	c_wait_box(2);
	c_sel(ni);
	c_sprite(spr_nicecream_ukelele_shy);
	c_wait_talk();
	c_var_instance(burgerpants_marker, "current_state", 10);
	c_wait(30);
	c_var_instance(burgerpants_marker, "current_state", 4);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EU* EVERYONE!!^1! LISTEN!!^1! GIRLFRIEND MUSIC!!!/", "obj_noellehouse_festival_slash_Step_0_gml_812_0");
	c_msgnextloc("\\EU* LET'S GO!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_813_0");
	c_talk_wait();
	c_wait(30);
	c_snd_play(snd_susie_strum_04);
	c_sel(ni);
	c_sprite(spr_nicecream_ukelele);
	c_var_lerp_to("image_index", 2, 12);
	c_var_instance(burgerpants_marker, "current_state", 5);
	c_wait(60);
	c_snd_play(snd_applause);
	c_var_instance(id, "crowd_bounce", true);
	c_wait(60);
	c_snd_play(snd_wing);
	c_var_lerp_to_instance(stage_cover_marker, "image_index", 16, 6, 3, "out");
	c_wait(6);
	c_snd_play(snd_locker);
	c_shake();
	c_var_instance(id, "crowd_bounce_stop", true);
	c_sel(ni);
	c_autodepth(0);
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_customfunc(function() {
		burgerpants_marker.x = 290;
		burgerpants_marker.y = 370;
		burgerpants_marker.depth = 95820;
		ni_actor.depth = 95830;

		with (obj_npc_facing) {
			facing = 0;
			dfacing = 0;
		}

		bratty_marker.x = 494;
		bratty_marker.y = 334;

		with (bratty_marker)
			scr_depth();

		catty_marker.x = 528;
		catty_marker.y = 342;

		with (catty_marker)
			scr_depth();

		lose_control();
	});
	c_sel(ni);
	c_autodepth(1);
	c_sprite(spr_nicecream_down_face_up);
	c_setxy(340, 359);
	c_flip("x");
	c_sel(kr);
	c_setxy(300, 510);
	c_facing("l");
	c_sel(su);
	c_setxy(275, 504);
	c_facing("l");
	c_sel(no);
	c_setxy(250, 501);
	c_facing("l");
	c_wait(30);
	c_customfunc(function() {
		close_crowd();
	});
	c_wait(30);
	c_pan(160, 240, 30);
	c_wait(45);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EG* Bro^1, you totally saved me^1! Thank you^1, man!/", "obj_noellehouse_festival_slash_Step_0_gml_910_0");
	c_msgnextloc("\\EG* So^1, uh^1, what happened to Pizzarina...^1? Is she...?/", "obj_noellehouse_festival_slash_Step_0_gml_911_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* The truth is..^1. actually^1, the truth is.../%", "obj_noellehouse_festival_slash_Step_0_gml_913_0");
	c_talk_wait();
	c_sel(ni);
	c_sprite(spr_nicecream_down_face_up_sad);
	c_wait(30);
	c_msgside("top");
	c_speaker("no_name");
	c_msgsetloc(0, "* There is no Pizzarina./", "obj_noellehouse_festival_slash_Step_0_gml_923_0");
	c_msgnextloc("* Someone I thought was a friend^1, was.../", "obj_noellehouse_festival_slash_Step_0_gml_924_0");
	c_msgnextloc("* They told me they were texting you to make you happy./", "obj_noellehouse_festival_slash_Step_0_gml_925_0");
	c_msgnextloc("* Then..^1. they..^1. they told me to take over./", "obj_noellehouse_festival_slash_Step_0_gml_926_0");
	c_msgnextloc("* Yeah..^1. the person texting you since yesterday..^1. was me./", "obj_noellehouse_festival_slash_Step_0_gml_927_0");
	c_msgnextloc("* ..^1. I..^1. I had doubts about whether it was right or not.../", "obj_noellehouse_festival_slash_Step_0_gml_928_0");
	c_msgnextloc("* Now^1, one hundred percent^1, I.../", "obj_noellehouse_festival_slash_Step_0_gml_929_0");
	c_msgnextloc("* I know it was wrong^1. And..^1./", "obj_noellehouse_festival_slash_Step_0_gml_930_0");
	c_msgnextloc("* I'm sorry./%", "obj_noellehouse_festival_slash_Step_0_gml_931_0");
	c_talk();
	c_wait_box(5);
	c_sel(ni);
	c_sprite(spr_nicecream_down_face_up_sad);
	c_wait_box(7);
	c_sel(ni);
	c_flip("x");
	c_addxy(-10, 0);
	c_wait_box(8);
	c_sel(ni);
	c_sprite(spr_nicecream_down_look_down);
	c_setxy(330, 359);
	c_wait_talk();
	c_wait(60);
	c_sel(ni);
	c_sprite(spr_nicecream_down_sweat);
	c_speaker("no_name");
	c_msgsetloc(0, "* Umm.../%", "obj_noellehouse_festival_slash_Step_0_gml_956_0");
	c_talk_wait();
	c_wait(30);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EG* /", "obj_noellehouse_festival_slash_Step_0_gml_962_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* S-So.../", "obj_noellehouse_festival_slash_Step_0_gml_964_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* /", "obj_noellehouse_festival_slash_Step_0_gml_966_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* Wh..^1. what do you.../", "obj_noellehouse_festival_slash_Step_0_gml_968_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* There is no Pizzarina./", "obj_noellehouse_festival_slash_Step_0_gml_970_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* R..^1. right.../", "obj_noellehouse_festival_slash_Step_0_gml_972_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* Pizzarina was you./", "obj_noellehouse_festival_slash_Step_0_gml_974_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* T..^1. technically.../", "obj_noellehouse_festival_slash_Step_0_gml_976_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* Hey man^1, I appreciate the honesty^1. Must've been tough./", "obj_noellehouse_festival_slash_Step_0_gml_978_0");
	c_msgnextloc("\\EG* Lemme be honest for a second^1, too./%", "obj_noellehouse_festival_slash_Step_0_gml_979_0");
	c_talk();
	c_wait_box(10);
	c_sel(ni);
	c_sprite(spr_nicecream_down_look_down);
	c_wait_talk();
	c_wait(30);
	c_var_instance(burgerpants_marker, "current_state", 11);
	c_wait_if(burgerpants_marker, "current_state", "=", 12);
	c_sel(ni);
	c_sprite(spr_nicecream_shock);
	c_shakeobj();
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EP* SCREW YOU^1! WHAT'S WRONG WITH YOU^1, PLAYING WITH MY EMOTIONS!?/", "obj_noellehouse_festival_slash_Step_0_gml_999_0");
	c_msgnextloc("\\EP* YOU THINK MY SUFFERING IS FUNNY!?/", "obj_noellehouse_festival_slash_Step_0_gml_1000_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* N..^1. no..^1. I..^1. I'm telling you the truth because.../", "obj_noellehouse_festival_slash_Step_0_gml_1002_0");
	c_msgnextloc("* I think you're great^1! I really liked talking to you^1, and.../", "obj_noellehouse_festival_slash_Step_0_gml_1003_0");
	c_msgnextloc("* If..^1. Pizzarina was real^1, she would have liked you^1, too!/%", "obj_noellehouse_festival_slash_Step_0_gml_1004_0");
	c_talk();
	c_wait_box(5);
	c_var_instance(burgerpants_marker, "pause_anim", true);
	c_sel(ni);
	c_sprite(spr_nicecream_down);
	c_delaycmd(9, "sprite", spr_nicecream_down_look_down);
	c_customfunc(function() {
		with (ni_actor)
			scr_lerp_var_instance(id, "x", x, x + 6, 8);
	});
	c_wait_talk();
	c_wait(30);
	c_var_instance(burgerpants_marker, "current_state", 6);
	c_customfunc(function() {
		burgerpants_marker.x = 290;
		burgerpants_marker.y = 370;
	});
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EG* Okay./%", "obj_noellehouse_festival_slash_Step_0_gml_1032_0");
	c_talk_wait();
	c_wait(30);
	c_sel(ni);
	c_sprite(spr_nicecream_down);
	c_speaker("no_name");
	c_msgsetloc(0, "* Okay?/", "obj_noellehouse_festival_slash_Step_0_gml_1041_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* I'm done./", "obj_noellehouse_festival_slash_Step_0_gml_1043_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* You're done?/", "obj_noellehouse_festival_slash_Step_0_gml_1045_0");
	c_facenext("burgerpants", "G");
	c_msgnextloc("\\EG* I quit./", "obj_noellehouse_festival_slash_Step_0_gml_1047_0");
	c_msgnextloc("\\EQ* I'm quitting my job^1. I'm quitting girlfriends./%", "obj_noellehouse_festival_slash_Step_0_gml_1048_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 13);
	c_wait(30);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\E2* I'M QUITTING PIZZA!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_1058_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "current_state", 11);
	c_wait_if(burgerpants_marker, "current_state", "=", 12);
	c_sel(ni);
	c_sprite(spr_nicecream_shock);
	c_jump(355, 343, 15, 15);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EP* NICE COOKIES THOUGH!^1! THEY LOOKED JUST LIKE ME!!!/", "obj_noellehouse_festival_slash_Step_0_gml_1071_0");
	c_msgnextloc("\\E2* AND JUST LIKE ME^1, THEY CRUMBLED!^1! AHAHAHAHAHA!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_1072_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "pause_anim", true);
	c_var_lerp_to_instance(burgerpants_marker, "x", 545, 30);
	c_wait(15);
	c_sel(ni);
	c_sprite(spr_nicecream_down_face_up);
	c_wait(15);
	c_customfunc(function() {
		nicecream_marker.sprite_index = spr_nicecream_down_face_up;
		nicecream_marker.x = ni_actor.x;
		nicecream_marker.y = ni_actor.y;
	});
	c_wait(1);
	c_customfunc(function() {
		nicecream_marker.visible = 1;
	});
	c_sel(ni);
	c_visible(0);
	var walk_time = 40;
	var kr_x_pos = 300;
	var kr_y_pos = 380;
	c_sel(kr);
	c_autodepth(0);
	c_depth(95820);
	c_walkdirect(kr_x_pos, kr_y_pos, walk_time);
	c_delayfacing(walk_time + 1, "r");
	var su_x_pos = kr_x_pos - 25;
	var su_y_pos = kr_y_pos - 6;
	c_sel(su);
	c_autodepth(0);
	c_depth(95820);
	c_facing("susieunhappy");
	c_walkdirect(su_x_pos, su_y_pos, walk_time);
	c_delayfacing(walk_time + 1, "r");
	var no_x_pos = kr_x_pos - 52;
	var no_y_pos = kr_y_pos - 9;
	c_sel(no);
	c_autodepth(0);
	c_depth(95820);
	c_facing("noelleunhappy");
	c_walkdirect(no_x_pos, no_y_pos, walk_time);
	c_delayfacing(walk_time + 1, "r");
	c_wait(walk_time + 1);
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\EC* (Damn^1, is that guy okay...?)/%", "obj_noellehouse_festival_slash_Step_0_gml_1140_0");
	c_talk_wait();
	c_customfunc(function() {
		with (burgerpants_marker)
			instance_destroy();
	});
	c_customfunc(function() {
		kris_marker = scr_marker(kr_actor.x, kr_actor.y, kr_actor.sprite_index);
	});
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(16);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1402, 1);
		scr_flag_set(1416, 1);

		with (obj_caterpillarchara)
			init = 0;
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 54 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	global.interact = 1;
	ca = actor_count + 1;
	ca_actor = instance_create(302, 370, obj_actor);
	scr_actor_setup(ca, ca_actor, "catty");
	ca_actor.sprite_index = spr_catty_back;
	ca_actor.visible = 0;
	c_waitcustom_end();
	c_customfunc(function() {
		snd_volume(murmur_sound, 0, 30);
	});
	c_pannable(1);
	c_pan(160, 100, 30);
	c_wait(45);
	c_customfunc(function() {
		part_crowd();

		with (catty_marker)
			instance_destroy();
	});
	c_sel(ca);
	c_visible(1);
	c_autowalk(0);
	c_autodepth(0);
	c_depth(stage_cover_marker.depth + 1);
	c_sprite(spr_catty_walk_up);
	c_imagespeed(0.2);
	c_walkdirect_wait(302, 250, 30);
	c_walkdirect_wait(316, 250, 8);
	c_sprite(spr_catty_ukelele);
	c_halt();
	c_wait(60);
	c_var_instance(burgerpants_marker, "current_state", 2);
	c_wait(30);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EH* Girl..^1. friend...?/", "obj_noellehouse_festival_slash_Step_0_gml_1227_0");
	c_facenext("catty", "2");
	c_msgnextloc("\\E2* LOL!^1! No way^1, you wish!!/", "obj_noellehouse_festival_slash_Step_0_gml_1229_0");
	c_msgnextloc("\\E2* OMG hey ladies!^1! This guy was^1, like^1, the class LOSER!!/", "obj_noellehouse_festival_slash_Step_0_gml_1230_0");
	c_msgnextloc("\\E8* He never had a girlfriend so I'm^1, like^1, SAVING him!!/", "obj_noellehouse_festival_slash_Step_0_gml_1231_0");
	c_msgnextloc("\\E2* Okay ready!^1? Three two one-and-a-half go!!/%", "obj_noellehouse_festival_slash_Step_0_gml_1232_0");
	c_talk();
	c_wait_box(2);
	c_var_instance(burgerpants_marker, "anim_index", 0);
	c_sel(ca);
	c_sprite(spr_catty_ukelele_tongue);
	c_wait_box(3);
	c_sel(ca);
	c_sprite(spr_catty_ukelele_point);
	c_wait_box(4);
	c_sel(ca);
	c_sprite(spr_catty_ukelele_tongue);
	c_wait_box(5);
	c_sel(ca);
	c_sprite(spr_catty_ukelele);
	c_wait_talk();
	c_wait(30);
	c_snd_play(snd_susie_strum_04);
	c_sel(ca);
	c_sprite(spr_catty_ukelele);
	c_var_lerp_to("image_index", 2, 12);
	c_var_instance(burgerpants_marker, "current_state", 5);
	c_wait(60);
	c_snd_play(snd_applause);
	c_var_instance(id, "crowd_bounce", true);
	c_wait(60);
	c_snd_play(snd_wing);
	c_var_lerp_to_instance(stage_cover_marker, "image_index", 16, 6, 3, "out");
	c_wait(6);
	c_snd_play(snd_locker);
	c_shake();
	c_var_instance(id, "crowd_bounce_stop", true);
	c_sel(ca);
	c_autodepth(0);
	c_customfunc(function() {
		burgerpants_marker.x = 282;
		burgerpants_marker.y = 370;
		burgerpants_marker.depth = 95830;

		with (obj_npc_facing) {
			facing = 0;
			dfacing = 0;
		}

		bratty_marker.x = 494;
		bratty_marker.y = 334;

		with (bratty_marker) {
			dtsprite = spr_bratty_mad;
			ltsprite = spr_bratty_mad;
			utsprite = spr_bratty_back;
			rtsprite = spr_bratty_mad;
			scr_depth();
		}

		nicecream_marker.sprite_index = spr_npc_nicecream;
		nicecream_marker.x = 536;
		nicecream_marker.y = 328;

		with (nicecream_marker)
			scr_depth();

		lose_control();
	});
	c_var_instance(burgerpants_marker, "current_state", 8);
	c_sel(ca);
	c_autodepth(0);
	c_depth(95820);
	c_sprite(spr_npc_catty);
	c_setxy(325, 373);
	c_sel(kr);
	c_setxy(350, 510);
	c_facing("l");
	c_sel(su);
	c_setxy(372, 504);
	c_facing("l");
	c_sel(no);
	c_setxy(402, 501);
	c_facing("l");
	c_wait(30);
	c_customfunc(function() {
		close_crowd();
	});
	c_wait(30);
	c_pan(160, 240, 30);
	c_wait(45);
	c_msgside("top");
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\EL* I don't get it..^1. if you're not Pizzarina^1.../", "obj_noellehouse_festival_slash_Step_0_gml_1354_0");
	c_msgnextloc("\\EN* Where IS her beautiful bikini'd ass?/%", "obj_noellehouse_festival_slash_Step_0_gml_1355_0");
	c_talk_wait();
	c_var_instance(burgerpants_marker, "anim_index", 1);
	c_sel(ca);
	c_autowalk(0);
	c_sprite(spr_catty_omg);
	c_image_speed(0.2);
	c_wait(30);
	c_speaker("catty");
	c_msgsetloc(0, "\\E5* OMG your girlfriend's name is like^1, PIZZA?/", "obj_noellehouse_festival_slash_Step_0_gml_1369_0");
	c_facenext("burgerpants", "O");
	c_msgnextloc("\\EO* ..^1. Yeah^1. Her NAME^1. was Pizza./", "obj_noellehouse_festival_slash_Step_0_gml_1371_0");
	c_msgnextloc("\\EW* ..^1. and she was the most beautiful girl in the WORLD./%", "obj_noellehouse_festival_slash_Step_0_gml_1372_0");
	c_talk();
	c_wait_box(2);
	c_var_instance(burgerpants_marker, "anim_index", 0);
	c_wait_talk();
	c_sel(ca);
	c_halt();
	c_sprite(spr_catty_surprise);
	c_halt();
	c_wait(30);
	c_sel(ca);
	c_imageindex(1);
	c_wait(30);
	c_sel(ca);
	c_sprite(spr_catty_omg_tears);
	c_wait(30);
	c_var_instance(burgerpants_marker, "anim_index", 1);
	c_customfunc(function() {
		catti_track[0] = snd_init("catti_confession.ogg");
		catti_track[1] = mus_loop_ext(catti_track[0], 1, 1);
		mus_volume(catti_track[1], 0, 0);
		mus_volume(catti_track[1], 0.7, 30);
	});
	c_speaker("catty");
	c_msgsetloc(0, "\\EA* OMG.../", "obj_noellehouse_festival_slash_Step_0_gml_1405_0");
	c_msgnextloc("\\EC* OMG that's so sweet.../", "obj_noellehouse_festival_slash_Step_0_gml_1406_0");
	c_msgnextloc("\\EC* Why wouldn't she come here if she was so beautiful...?/", "obj_noellehouse_festival_slash_Step_0_gml_1407_0");
	c_msgnextloc("\\E9* OMG..^1. what if she^1, like^1,/", "obj_noellehouse_festival_slash_Step_0_gml_1408_0");
	c_msgnextloc("\\EA* Died...???/", "obj_noellehouse_festival_slash_Step_0_gml_1409_0");
	c_facenext("burgerpants", "T");
	c_msgnextloc("\\ET* What??^1? Why would she.../", "obj_noellehouse_festival_slash_Step_0_gml_1411_0");
	c_facenext("catty", 0);
	c_msgnextloc("\\EB* I'm SO sorry..^1. OMG I'm SO sorry.../", "obj_noellehouse_festival_slash_Step_0_gml_1413_0");
	c_msgnextloc("\\EC* Pizza..^1. she was like^1, so young..^1. and cheesy.../%", "obj_noellehouse_festival_slash_Step_0_gml_1414_0");
	c_talk();
	c_wait_box(2);
	c_sel(ca);
	c_sprite(spr_catty_omg_tears_look_down);
	c_wait_box(4);
	c_var_instance(burgerpants_marker, "current_state", 9);
	c_wait_box(7);
	c_sel(ca);
	c_sprite(spr_catty_omg_tears_close_eyes);
	c_wait_talk();
	c_wait(15);
	c_var_instance(burgerpants_marker, "current_state", 14);
	c_wait(30);
	c_var_instance(burgerpants_marker, "state_init", false);
	c_wait(30);
	c_var_instance(burgerpants_marker, "current_state", 15);
	c_speaker("burgerpants");
	c_msgsetloc(0, "\\ES* Hey^1, uh..^1. don't cry^1, uh..^1. it'll be okay./%", "obj_noellehouse_festival_slash_Step_0_gml_1438_0");
	c_talk_wait();
	c_wait(30);
	c_sel(ca);
	c_sprite(spr_catty_omg_tears_hands_down);
	c_halt();
	c_wait(30);
	c_imageindex(1);
	c_var_instance(burgerpants_marker, "pause_anim", true);
	c_speaker("catty");
	c_msgsetloc(0, "\\EC* OMG you're actually so sweet???/", "obj_noellehouse_festival_slash_Step_0_gml_1453_0");
	c_msgnextloc("\\E9* It like^1, sucks^1, if your girlfriend^1, like^1, died^1, but.../", "obj_noellehouse_festival_slash_Step_0_gml_1454_0");
	c_msgnextloc("\\EA* Her name is^1, like^1, making me hungry?/", "obj_noellehouse_festival_slash_Step_0_gml_1455_0");
	c_msgnextloc("\\EC* Can we..^1. can we go to ICE-E's?/", "obj_noellehouse_festival_slash_Step_0_gml_1456_0");
	c_facenext("burgerpants", "S");
	c_msgnextloc("\\ES* Yeah^1, uh..^1. sure?/", "obj_noellehouse_festival_slash_Step_0_gml_1458_0");
	c_facenext("catty", "C");
	c_msgnextloc("\\EC* Do you think.../", "obj_noellehouse_festival_slash_Step_0_gml_1460_0");
	c_msgnextloc("\\EB* (sniff)/", "obj_noellehouse_festival_slash_Step_0_gml_1461_0");
	c_msgnextloc("\\EC* Do you like^1, think^1, we could be like^1, a band?/", "obj_noellehouse_festival_slash_Step_0_gml_1462_0");
	c_facenext("burgerpants", "T");
	c_msgnextloc("\\ET* A band?/", "obj_noellehouse_festival_slash_Step_0_gml_1464_0");
	c_facenext("catty", "C");
	c_msgnextloc("\\EC* Like^1, music?/", "obj_noellehouse_festival_slash_Step_0_gml_1466_0");
	c_facenext("burgerpants", "S");
	c_msgnextloc("\\ES* Uhh^1, sure^1! Yeah^1, uh.../", "obj_noellehouse_festival_slash_Step_0_gml_1468_0");
	c_facenext("catty", "4");
	c_msgnextloc("\\E4* OMG let's go I'm starving!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_1470_0");
	c_talk();
	c_wait_box(1);
	c_sprite(spr_catty_omg_tears_close_eyes);
	c_wait_box(2);
	c_sprite(spr_catty_omg_tears_look_down);
	c_wait_box(5);
	c_wait_box(7);
	c_sprite(spr_catty_omg_tears_close_eyes);
	c_wait_box(9);
	c_sprite(spr_catty_omg_tears_look_down);
	c_wait_box(11);
	c_wait_box(15);
	c_wait_box(17);
	c_sprite(spr_npc_catty_wave);
	c_customfunc(function() {
		snd_free(catti_track[0]);
	});
	c_wait_talk();
	c_sel(ca);
	c_autodepth(0);
	c_depth(95930);
	c_walkdirect_wait(320, 373, 6);
	c_sprite(spr_npc_catty_wave_left);
	c_var_instance(burgerpants_marker, "current_state", 9);
	c_snd_play(snd_grab);
	c_customfunc(function() {
		with (burgerpants_marker)
			scr_shakeobj();
	});
	c_wait(15);
	c_stickto(burgerpants_marker, 10);
	c_var_instance(burgerpants_marker, "current_state", 16);
	c_var_lerp_to_instance(burgerpants_marker, "x", 545, 40);
	c_wait(75);
	c_customfunc(function() {
		if (scr_flag_get(1403) == 0)
			scr_flag_set(1403, 3);
	});
	c_waitcustom();
}

if (con == 60 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1406) == 0) {
		scr_flag_set(1406, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* ..^1. phew^1. In the end^1, if he's smiling^1, that's all I can ask for./", "obj_noellehouse_festival_slash_Step_0_gml_1550_0");
		msgnextloc("* I feel like..^1. I'm getting inspiration for a new ice cream flavor!/", "obj_noellehouse_festival_slash_Step_0_gml_1551_0");
		msgnextloc("* \"Pizza and Poison!\" ..^1. the poison would be green apple syrup!/%", "obj_noellehouse_festival_slash_Step_0_gml_1552_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* It's beautiful^1, isn't it?/", "obj_noellehouse_festival_slash_Step_0_gml_1556_0");
		msgnextloc("* I wonder.../", "obj_noellehouse_festival_slash_Step_0_gml_1557_0");
		msgnextloc("* If she'll still ask me to text him for her./%", "obj_noellehouse_festival_slash_Step_0_gml_1558_0");
	}

	d_make();
}

if (con == 62 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1406) == 0) {
		scr_flag_set(1406, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* Well..^1. he never got the girl^1, but he made a new friend./", "obj_noellehouse_festival_slash_Step_0_gml_1575_0");
		msgnextloc("* Pretty soon^1, the sun will come out^1, and it'll be smiling^1, too./", "obj_noellehouse_festival_slash_Step_0_gml_1576_0");
		msgnextloc("* I feel like I'm coming up with a new ice cream flavor./", "obj_noellehouse_festival_slash_Step_0_gml_1577_0");
		msgnextloc("* \"Pizza and Cat Hair\"./", "obj_noellehouse_festival_slash_Step_0_gml_1578_0");
		msgnextloc("* ..^1. the cat hair will be shredded purple beet!/%", "obj_noellehouse_festival_slash_Step_0_gml_1579_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* ..^1. maybe I never needed to do anything to make him happy./", "obj_noellehouse_festival_slash_Step_0_gml_1583_0");
		msgnextloc("* ..^1. even though I can't shake the feeling.../", "obj_noellehouse_festival_slash_Step_0_gml_1584_0");
		msgnextloc("* I wish..^1. I wish I had some way to make him happy^1, too./%", "obj_noellehouse_festival_slash_Step_0_gml_1585_0");
	}

	d_make();
}

if (con == 70 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1408) == 0)
		scr_flag_set(1408, 1);

	if (scr_flag_get(1415) == 0) {
		scr_flag_set(1415, 1);
		scr_speaker("bratty");
		msgsetloc(0, "\\E8* Y'know^1, like^1, I.../", "obj_noellehouse_festival_slash_Step_0_gml_1607_0");
		msgnextloc("\\E9* It's really^1, like..^1. all that grody pizza guy's fault^1, y'know?/", "obj_noellehouse_festival_slash_Step_0_gml_1608_0");
		msgnextloc("\\E8* I was just..^1. I was just^1, like.../", "obj_noellehouse_festival_slash_Step_0_gml_1609_0");
		msgnextloc("\\E7* .../", "obj_noellehouse_festival_slash_Step_0_gml_1610_0");
		msgnextloc("\\E8* K..^1. Krissy^1, go tell bunny boy^1, like.../", "obj_noellehouse_festival_slash_Step_0_gml_1611_0");
		msgnextloc("\\E9* He's too good for that guy^1, y'know?/", "obj_noellehouse_festival_slash_Step_0_gml_1612_0");
		msgnextloc("\\E8* Y'know^1, Bratty said so^1. And I'm like^1, always right^1, right?/%", "obj_noellehouse_festival_slash_Step_0_gml_1613_0");
		d_make();
	} else if (scr_flag_get(1415) == 1) {
		scr_speaker("bratty");
		msgsetloc(0, "\\E8* K..^1. Krissy^1, g-go tell bunny boy it's not my fault^1. Haha./%", "obj_noellehouse_festival_slash_Step_0_gml_1618_0");
		d_make();
	} else if (scr_flag_get(1415) == 2) {
		con = 72;
	} else {
		scr_speaker("bratty");
		msgsetloc(0, "\\E9* .../%", "obj_noellehouse_festival_slash_Step_0_gml_1626_0");
		d_make();
	}
}

if (con == 72 && !d_ex()) {
	con = 95;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	br = actor_count + 1;
	br_actor = instance_create(bratty_marker.x, bratty_marker.y, obj_actor);
	scr_actor_setup(br, br_actor, "bratty");
	br_actor.sprite_index = bratty_marker.sprite_index;
	bratty_marker.visible = 0;
	c_sel(br);
	c_sprite(spr_bratty_shocked);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E7* ..^1. he said..^1. what?/%", "obj_noellehouse_festival_slash_Step_0_gml_1651_0");
	c_talk_wait();
	c_sel(br);
	c_sprite(spr_bratty_disappointed);
	c_wait(30);
	c_speaker("bratty");
	c_msgsetloc(0, "\\E8* .../", "obj_noellehouse_festival_slash_Step_0_gml_1661_0");
	c_msgnextloc("\\E9* ..^1. that..^1. makes sense./%", "obj_noellehouse_festival_slash_Step_0_gml_1662_0");
	c_talk_wait();
	c_customfunc(function() {
		scr_flag_set(1415, 3);
		bratty_marker.visible = 1;
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 74 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1406) == 0)
		scr_flag_set(1406, 1);

	if (scr_flag_get(1415) == 1) {
		scr_flag_set(1415, 2);
		scr_speaker("no_name");
		msgsetloc(0, "* ..^1. Bratty?/", "obj_noellehouse_festival_slash_Step_0_gml_1693_0");
		msgnextloc("* .../", "obj_noellehouse_festival_slash_Step_0_gml_1694_0");
		msgnextloc("* I don't have any friends named that./%", "obj_noellehouse_festival_slash_Step_0_gml_1695_0");
		d_make();
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (There's no response...)/%", "obj_noellehouse_festival_slash_Step_0_gml_1700_0");
		d_make();
	}
}

if (con == 76 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1408) == 0) {
		scr_flag_set(1408, 1);
		scr_speaker("bratty");
		msgsetloc(0, "\\EB* What the-- what the hell?!/", "obj_noellehouse_festival_slash_Step_0_gml_1716_0");
		msgnextloc("\\EC* How does HE deserve HER!?/", "obj_noellehouse_festival_slash_Step_0_gml_1717_0");
		msgnextloc("\\ED* I like..^1. God^1, I should've like.../", "obj_noellehouse_festival_slash_Step_0_gml_1718_0");
		msgnextloc("\\EC* Poisoned or killed him^1. Like^1, evil style^1. Damn it!/%", "obj_noellehouse_festival_slash_Step_0_gml_1719_0");
	} else {
		scr_speaker("bratty");
		msgsetloc(0, "\\EC* What^1? I sound jealous and toxic^1? Like^1, shut up?/", "obj_noellehouse_festival_slash_Step_0_gml_1723_0");
		msgnextloc("\\EB* I'm actually like^1, the opposite^1? Healing^1, and like^1, CORRECT?/", "obj_noellehouse_festival_slash_Step_0_gml_1724_0");
		msgnextloc("\\EC* She's just like^1, my copy^1, right^1? So like.../", "obj_noellehouse_festival_slash_Step_0_gml_1725_0");
		msgnextloc("\\ED* She should have like^1, MY standards^1, too!^1? Damnit!/%", "obj_noellehouse_festival_slash_Step_0_gml_1726_0");
	}

	d_make();
}

if (con == 80 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1407) == 0) {
		scr_flag_set(1407, 1);
		scr_speaker("catty");
		msgsetloc(0, "\\E9* Woah^1, the enemy alligator girl was his girlfriend?!/", "obj_noellehouse_festival_slash_Step_0_gml_1743_0");
		msgnextloc("\\E2* OMG!!^1! Way to go enemy alligator girl!!/", "obj_noellehouse_festival_slash_Step_0_gml_1744_0");
		msgnextloc("\\E6* I never thought ANYONE would like her!^1! LOL/%", "obj_noellehouse_festival_slash_Step_0_gml_1745_0");
	} else {
		scr_speaker("catty");
		msgsetloc(0, "\\E9* OMG^1, the loser boy and the hot evil girl hooking up?/", "obj_noellehouse_festival_slash_Step_0_gml_1749_0");
		msgnextloc("\\E2* He must've given her^1, like^1, the boy version of toxoplasmosis^1! LOL/%", "obj_noellehouse_festival_slash_Step_0_gml_1750_0");
	}

	d_make();
}

if (con == 82 && !d_ex()) {
	con = 100;

	if (scr_flag_get(1407) == 0) {
		scr_flag_set(1407, 1);
		scr_speaker("catty");
		msgsetloc(0, "\\E9* OMG..^1. Like^1, what just happened???/", "obj_noellehouse_festival_slash_Step_0_gml_1767_0");
		msgnextloc("\\E2* I^1, like^1, didn't hear anything except \"cookies\"^1! LOL/%", "obj_noellehouse_festival_slash_Step_0_gml_1768_0");
	} else {
		scr_speaker("catty");
		msgsetloc(0, "\\E6* ..^1. so like^1, are there free cookies?/%", "obj_noellehouse_festival_slash_Step_0_gml_1772_0");
	}

	d_make();
}

if (con == 40 && !d_ex()) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1900) == 0) {
		scr_flag_set(1900, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* I'm Milklooker/", "obj_noellehouse_festival_slash_Step_0_gml_1790_0");
		msgnextloc("* I am here hoping they play the natural sounds of milk/%", "obj_noellehouse_festival_slash_Step_0_gml_1786_0");
		d_make();
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* I might be Milklooker but I can also be Milklistener/%", "obj_noellehouse_festival_slash_Step_0_gml_1796_0");
		d_make();
	}
}

if (con == 110 && !d_ex()) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1453) == 0)
		scr_flag_set(1453, 1);

	scr_speaker("no_name");
	msgsetloc(0, "* That didn't sound very much like milk/", "obj_noellehouse_festival_slash_Step_0_gml_1803_0");
	msgnextloc("* But I'll just keep standing here/", "obj_noellehouse_festival_slash_Step_0_gml_1804_0");
	msgnextloc("* In case this is like the opening or something/%", "obj_noellehouse_festival_slash_Step_0_gml_1805_0");
	d_make();
}

if (con == 120 && !d_ex()) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Stop talking you're ruining the awkward silence/%", "obj_noellehouse_festival_slash_Step_0_gml_1815_0");
	d_make();
}

if (con == 42 && !d_ex()) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1409) == 0) {
		scr_flag_set(1409, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* Ummmmmmmmmmmm/", "obj_noellehouse_festival_slash_Step_0_gml_1831_0");
		msgnextloc("* Well that was awkward/", "obj_noellehouse_festival_slash_Step_0_gml_1832_0");
		msgnextloc("* They're married now???/", "obj_noellehouse_festival_slash_Step_0_gml_1833_0");
		msgnextloc("* No one played any milk noises very cool (not)/%", "obj_noellehouse_festival_slash_Step_0_gml_1834_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* Splash splash splash (Have to make my own milk noises not cool)/%", "obj_noellehouse_festival_slash_Step_0_gml_1838_0");
	}

	d_make();
}

if (con == 44 && !d_ex()) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1409) == 0) {
		scr_flag_set(1409, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* Well well well/", "obj_noellehouse_festival_slash_Step_0_gml_1856_0");
		msgnextloc("* As usual cats win/", "obj_noellehouse_festival_slash_Step_0_gml_1857_0");
		msgnextloc("* Meaning me/", "obj_noellehouse_festival_slash_Step_0_gml_1858_0");
		msgnextloc("* If she's occupied by him/", "obj_noellehouse_festival_slash_Step_0_gml_1859_0");
		msgnextloc("* The milk will be mine/%", "obj_noellehouse_festival_slash_Step_0_gml_1860_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* Move it along losers/", "obj_noellehouse_festival_slash_Step_0_gml_1864_0");
		msgnextloc("* My turf is expanding and you're standing in it/%", "obj_noellehouse_festival_slash_Step_0_gml_1865_0");
	}

	d_make();
}

if (con == 46 && !d_ex()) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1409) == 0)
		scr_flag_set(1409, 1);

	scr_speaker("no_name");
	msgsetloc(0, "* Well well well/", "obj_noellehouse_festival_slash_Step_0_gml_1884_0");
	msgnextloc("* The truth hurts/", "obj_noellehouse_festival_slash_Step_0_gml_1885_0");
	msgnextloc("* But it may lead to the best outcome/", "obj_noellehouse_festival_slash_Step_0_gml_1886_0");
	msgnextloc("* ..^1. If your a loser!!!!!!!!!^1! !!!!!!!!!!!!!!!!!!!/%", "obj_noellehouse_festival_slash_Step_0_gml_1887_0");
	d_make();
}

if (con == 48 && !d_ex()) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Going to be honest^1, I thought this was a drive-in movie.../", "obj_noellehouse_festival_slash_Step_0_gml_1900_0");
	msgnextloc("* And I'm very disappointed right now./%", "obj_noellehouse_festival_slash_Step_0_gml_1901_0");
	d_make();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 95;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	var walk_time = 40;
	var kr_x_pos = 350;
	var kr_y_pos = 380;
	c_sel(kr);
	c_autodepth(0);
	c_depth(95820);
	c_walkdirect(kr_x_pos, kr_y_pos, walk_time);
	c_delayfacing(walk_time + 1, "d");
	var su_x_pos = kr_x_pos + 25;
	var su_y_pos = kr_y_pos - 6;
	c_sel(su);
	c_autodepth(0);
	c_depth(95820);
	c_walkdirect(su_x_pos, su_y_pos, walk_time);
	c_delayfacing(walk_time + 1, "l");
	var no_x_pos = kr_x_pos + 52;
	var no_y_pos = kr_y_pos - 9;
	c_sel(no);
	c_autodepth(0);
	c_depth(95820);
	c_walkdirect(no_x_pos, no_y_pos, walk_time);
	c_delayfacing(walk_time + 1, "l");
	c_wait(walk_time + 1);
	c_wait(30);
	scr_smallface(0, "susie", 12, "left", (cameray() / 2) + 50, stringsetloc("Uhh... alright.", "obj_noellehouse_festival_slash_Step_0_gml_1949_0"));
	scr_smallface(1, "noelle", 18, "left", (cameray() / 2) + 110, stringsetloc("Kris...? Why did we hide in the trees to watch that?", "obj_noellehouse_festival_slash_Step_0_gml_1950_0"));
	c_speaker("no_name");
	c_msgsetloc(0, "\\f0 ^1 \\f1 ^3/%", "obj_noellehouse_festival_slash_Step_0_gml_1953_0");
	c_talk_wait();
	c_customfunc(function() {
		with (burgerpants_marker)
			instance_destroy();
	});
	c_customfunc(function() {
		kris_marker = scr_marker(kr_actor.x, kr_actor.y, kr_actor.sprite_index);
	});
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(16);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1402, 1);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 95 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = 100;
	snd_free_all();
	milk_marker.x = milk_marker.xstart;
	milk_marker.y = milk_marker.ystart;

	with (milk_block)
		instance_destroy();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;

	if (event_started) {
		if (scr_flag_get(1403) == 0) {
			show_talk_prompt(bratty_marker);
			show_talk_prompt(nicecream_marker, -10, 6);
			show_talk_prompt(catty_marker);

			with (obj_npc_facing)
				facing = 2;
		}
	} else {
		con = 0;
	}

	with (kris_marker)
		instance_destroy();

	with (bratty_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (catty_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (milk_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (snail_marker) {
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
