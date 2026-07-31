if (con < 0)
	exit;

if (con == 0) {
	con = 1;
	alarm[0] = 1;
	global.interact = 1;
	global.facing = 0;
}

if (con == 2) {
	con = 3;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	no = actor_count + 1;
	no_actor = instance_create(x, y, obj_actor);
	scr_actor_setup(no, no_actor, "noelle");
	no_actor.sprite_index = spr_noelle_table_sit;
	c_var_instance(id, "ocean_sound_start", true);
	c_sel(no);
	c_setxy(128, 123);
	c_sel(su);
	c_sprite(spr_susie_table_sit);
	c_setxy(81, 121);
	c_sel(kr);
	c_sprite(spr_kris_table);
	c_setxy(83, 158);
	c_customfunc(function() {
		blackall.depth = 4000;
	});
	c_wait(60);
	c_msgside("top");
	c_speaker("noelle");
	c_fefc(0, 0);
	c_msgsetloc(0, "\\E8* Fahaha^1! When did you say you made up that song?/%", "obj_ch5_LW20_slash_Step_0_gml_123_0");
	c_talk_wait();
	c_wait(15);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "\\E7* ..^1. okay^1, now you do one./%", "obj_ch5_LW20_slash_Step_0_gml_130_0");
	c_talk_wait();
	c_wait(15);
	c_speaker("noelle");
	c_fefc(0, 0);
	c_msgsetloc(0, "\\E3* Me^1? Um^1, OK.../%", "obj_ch5_LW20_slash_Step_0_gml_137_0");
	c_talk_wait();
	c_wait(30);
	c_customfunc(function() {
		if (scr_flag_get(1743) == 0) {
			with (obj_border_controller)
				show_border(0.011);
		}
	});
	c_var_lerp_to_instance(blackall, "image_alpha", 0, 90);
	c_wait(105);
	c_customfunc(function() {
		blackall.depth = -110;
	});
	c_sel(no);
	c_autowalk(0);
	c_sprite(spr_noelle_table_sit_lookup);
	c_halt();
	c_speaker("noelle");
	c_msgsetloc(0, "\\EJ* O French fry on the floor..^1. it's you that I adore.../", "obj_ch5_LW20_slash_Step_0_gml_165_0");
	c_msgnextloc("\\EF* Greasy and salty and lots lots..^1. more?/%", "obj_ch5_LW20_slash_Step_0_gml_166_0");
	c_talk();
	c_wait_box(1);
	c_sel(no);
	c_sprite(spr_noelle_table_sit);
	c_wait_talk();
	c_wait(30);
	c_sel(no);
	c_sprite(spr_noelle_table_blush_look_down);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_table_sit_expressions);
	c_imageindex(1);
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Hahahah^1! Dude^1, you could be like^1, a pro music guy!/", "obj_ch5_LW20_slash_Step_0_gml_190_0");
	c_facenext("noelle", "3");
	c_msgnextloc("\\E3* Ha^1, um..^1. it's never really been my talent./", "obj_ch5_LW20_slash_Step_0_gml_192_0");
	c_facenext("susie", "6");
	c_msgnextloc("\\E6* Really^1? 'Cause even when it's dumb stuff^1, your singing's.../", "obj_ch5_LW20_slash_Step_0_gml_194_0");
	c_msgnextloc("\\EM* ..^1. I really like it./", "obj_ch5_LW20_slash_Step_0_gml_195_0");
	c_facenext("noelle", "6");
	c_msgnextloc("\\E6* Umm^1, thanks^1, Susie.../%", "obj_ch5_LW20_slash_Step_0_gml_197_0");
	c_talk();
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_table_eyeright);
	c_sel(su);
	c_imageindex(3);
	c_wait_box(4);
	c_sel(no);
	c_sprite(spr_noelle_table_sit_lookup);
	c_wait_box(5);
	c_sel(no);
	c_sprite(spr_noelle_table_blush_look_down);
	c_sel(su);
	c_imageindex(0);
	c_wait_box(7);
	c_wait_talk();
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_table_sit_expressions);
	c_imageindex(0);
	c_sel(no);
	c_sprite(spr_noelle_table_sit);
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Man^1, today was.../", "obj_ch5_LW20_slash_Step_0_gml_234_0");
	c_msgnextloc("\\Eo* ..^1. probably one of the best days ever./%", "obj_ch5_LW20_slash_Step_0_gml_235_0");
	c_talk_wait();
	var water_y_offset;

	if (failed_w) {
		c_customfunc(function() {
			show_nothing_overlay();
		});
		c_sel(no);
		c_visible(0);
		c_sel(su);
		c_sprite(spr_susie_noelle_lift_walk_water_right);
		c_setxy(468, 100);
		c_var_instance(phone_thrown, "visible", 0);
		c_pannable(1);
		c_pan(240, cameray(), 1);
		c_wait(1);
		c_customfunc(function() {
			show_nothing_text();
		});
		c_wait_if(id, "w_nothing_active", "=", false);
		c_customfunc(function() {
			with (w_nothing)
				hide_overlay();
		});
	} else {
		c_wait(15);
		c_sel(no);
		c_sprite(spr_noelle_table_blush_look_down);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E6* ..^1. yeah./", "obj_ch5_LW20_slash_Step_0_gml_294_0");
		c_facenext("susie", "T");
		c_msgnextloc("\\ET* ..^1. kinda sucks it's almost over^1, huh?/", "obj_ch5_LW20_slash_Step_0_gml_296_0");
		c_facenext("noelle", "1");
		c_msgnextloc("\\E1* Huh?/", "obj_ch5_LW20_slash_Step_0_gml_298_0");
		c_msgnextloc("\\E2* Oh^1, gosh^1, the sun's setting!/", "obj_ch5_LW20_slash_Step_0_gml_299_0");
		c_msgnextloc("\\E3* How long have we been talking?/", "obj_ch5_LW20_slash_Step_0_gml_300_0");
		c_facenext("susie", "A");
		c_msgnextloc("\\EA* Uh..^1. probably like..^1. hours?/", "obj_ch5_LW20_slash_Step_0_gml_302_0");
		c_facenext("noelle", "3");
		c_msgnextloc("\\E3* ..^1. gosh^1, should we wake up Kris...?/%", "obj_ch5_LW20_slash_Step_0_gml_304_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_table_sit_lookdown);
		c_sel(su);
		c_imageindex(0);
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_table_eyeright);
		c_wait_box(8);
		c_sel(no);
		c_sprite(spr_noelle_table_sit_lookdown);
		c_sel(su);
		c_imageindex(3);
		c_wait_box(10);
		c_sel(no);
		c_sprite(spr_noelle_table_laugh);
		c_imageindex(0);
		c_wait_talk();
		c_sel(su);
		c_sprite(spr_susie_table_look_kris);
		c_wait(30);
		c_sel(no);
		c_sprite(spr_noelle_table_sit);
		c_speaker("susie");
		c_msgsetloc(0, "\\E8* Well^1, just the two of us is cool sometimes^1, too./", "obj_ch5_LW20_slash_Step_0_gml_339_0");
		c_facenext("noelle", "Q");
		c_msgnextloc("\\EQ* ..^1. faha^1, yeah./%", "obj_ch5_LW20_slash_Step_0_gml_341_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_table_blush_look_down);
		c_wait_talk();
		c_wait(30);
		c_sel(su);
		c_sprite(spr_susie_table_sit);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E6* Y'know^1, Susie^1, I.../%", "obj_ch5_LW20_slash_Step_0_gml_361_0");
		c_talk_wait();
		c_customfunc(function() {
			scr_script_repeat(function() {
				snd_play_x(snd_phone, 0.7, 1);
			}, -1, 60);
		});
		c_sel(su);
		c_sprite(spr_susie_table_sit);
		c_sel(no);
		c_sprite(spr_noelle_table_eyeright);
		c_emote("!", 30);
		c_wait(30);
		c_sprite(spr_noelle_table_phone_get);
		c_halt();
		c_var_lerp("image_index", 0, 4, 16);
		c_wait(30);
		c_sprite(spr_noelle_table_phone_annoyed);
		c_speaker("noelle");
		c_msgsetloc(0, "\\EA* Ugh^1, not NOW^1, mom./", "obj_ch5_LW20_slash_Step_0_gml_386_0");
		c_msgnextloc("\\EA* I know she's gonna ask if I'm with you.../", "obj_ch5_LW20_slash_Step_0_gml_387_0");
		c_facenext("susie", "D");
		c_msgnextloc("\\ED* .../", "obj_ch5_LW20_slash_Step_0_gml_389_0");
		c_facenext("noelle", "9");
		c_msgnextloc("\\E9* But I guess..^1. I can't not answer it.../%", "obj_ch5_LW20_slash_Step_0_gml_391_0");
		c_talk();
		c_wait_box(5);
		c_sel(no);
		c_sprite(spr_noelle_table_phone_check);
		c_wait_talk();
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_table_phone_throw);
		c_halt();
		c_var_lerp_to("image_index", 4, 6);
		c_wait(6);
		c_sel(no);
		c_sprite(spr_noelle_table_phone_grabbed);
		c_shakeobj();
		c_snd_play(snd_grab);
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\E2* 'less you lost your phone again^1, right?/%", "obj_ch5_LW20_slash_Step_0_gml_416_0");
		c_talk_wait();
		c_sel(su);
		c_var_lerp_to("image_index", 8, 8);
		c_wait_if(su_actor, "image_index", ">=", 6);
		c_var_instance(id, "phone_throw", true);
		c_snd_play(snd_wing);
		c_customfunc(function() {
			scr_script_repeat_stop();
		});
		c_sel(no);
		c_sprite(spr_noelle_table_phone_thrown_shock);
		c_wait(1);
		c_sel(su);
		c_imageindex(3);
		c_wait(50);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Then you'd have to keep hanging out./", "obj_ch5_LW20_slash_Step_0_gml_439_0");
		c_facenext("noelle", "M");
		c_msgnextloc("\\EM* Well^1, um..^1. that's convincing./", "obj_ch5_LW20_slash_Step_0_gml_441_0");
		c_facenext("susie", "9");
		c_msgnextloc("\\E9* Heh.../%", "obj_ch5_LW20_slash_Step_0_gml_443_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_table_blush_look_down);
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_table_sit_lookup);
		c_wait_talk();
		c_wait(30);
		c_sel(su);
		c_sprite(spr_susie_table_phone_nervous);
		c_sel(no);
		c_sprite(spr_noelle_table_sit_lookdown);
		c_speaker("susie");
		c_msgsetloc(0, "\\EG* Uh..^1. I didn't hurt your phone though^1, right?/", "obj_ch5_LW20_slash_Step_0_gml_467_0");
		c_facenext("noelle", "4");
		c_msgnextloc("\\E4* Umm^1, should we check?/%", "obj_ch5_LW20_slash_Step_0_gml_469_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_table_laugh);
		c_wait_talk();
		c_wait(15);
		c_sound_play(snd_wing);
		c_sel(su);
		c_autodepth(0);
		c_depth(969000);
		c_autowalk(1);
		c_facing("u");
		c_setxy(75, 104);
		c_shakeobj();
		c_sel(no);
		c_autodepth(0);
		c_depth(968000);
		c_autowalk(1);
		c_facing("u");
		c_setxy(127, 104);
		c_shakeobj();
		c_wait(15);
		c_pannable(1);
		c_pan(190, cameray(), 60);
		c_sel(su);
		c_walkdirect(339, 92, 60);
		c_sel(no);
		c_walkdirect_wait(311, 89, 60);
		c_wait(5);
		c_speaker("susie");
		c_msgsetloc(0, "\\EA* Nice^1. Looks unbroken^1. Ish./%", "obj_ch5_LW20_slash_Step_0_gml_513_0");
		c_talk_wait();
		c_var_instance(phone_thrown, "visible", 0);
		c_sel(su);
		c_visible(0);
		c_sel(no);
		c_autowalk(0);
		c_sprite(spr_susie_noelle_beach_phone_give);
		c_halt();
		c_wait(4);
		c_sound_play_x(snd_wing, 1, 1.2);
		c_imageindex(1);
		c_wait(4);
		c_imageindex(2);
		c_wait(4);
		c_imageindex(3);
		c_wait(4);
		c_imageindex(4);
		c_wait(15);
		c_msgside("bottom");
		c_speaker("susie");
		c_msgsetloc(0, "\\Eo* Here^1. The honors of your phone./%", "obj_ch5_LW20_slash_Step_0_gml_541_0");
		c_talk_wait();
		c_sound_play(snd_noise);
		c_imageindex(5);
		c_wait(6);
		c_imageindex(6);
		c_wait(6);
		c_imageindex(7);
		c_wait(6);
		c_imageindex(8);
		c_speaker("noelle");
		c_msgsetloc(0, "\\ER* Aww^1, with the sunset and everything.../%", "obj_ch5_LW20_slash_Step_0_gml_555_0");
		c_talk_wait();
		c_sel(no);
		c_autowalk(1);
		c_facing("r");
		c_sel(su);
		c_facing("l");
		c_visible(1);
		c_wait(30);
		c_sel(no);
		c_sprite(spr_noelle_walk_right_blush);
		c_halt();
		c_sel(su);
		c_sprite(spr_susie_surprised_left_lw);
		c_halt();
		c_speaker("noelle");
		c_msgsetloc(0, "\\ES* ..^1. Susie^1, would you..^1. wanna watch it?/", "obj_ch5_LW20_slash_Step_0_gml_578_0");
		c_facenext("susie", "7");
		c_msgnextloc("\\E7* The horror compilation on your phone?/", "obj_ch5_LW20_slash_Step_0_gml_580_0");
		c_facenext("noelle", "8");
		c_msgnextloc("\\E8* Faha^1, no^1, the sunset^1, silly./", "obj_ch5_LW20_slash_Step_0_gml_582_0");
		c_facenext("susie", "w");
		c_msgnextloc("\\Ew* Oh^1. Uhh..^1. yeah^1. Sure!/%", "obj_ch5_LW20_slash_Step_0_gml_584_0");
		c_talk();
		c_wait_box(4);
		c_sel(no);
		c_autowalk(0);
		c_sprite(spr_noelle_laugh_right);
		c_imagespeed(0.2);
		c_wait_box(6);
		c_sel(no);
		c_sprite(spr_noelle_walk_right_lw);
		c_halt();
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_halt();
		c_wait_talk();
		c_wait(5);
		c_pan(240, cameray(), 30);
		c_sel(su);
		c_walkdirect(358, 73, 30);
		c_delayfacing(31, "r");
		c_sel(no);
		c_autowalk(1);
		c_walkdirect_wait(338, 97, 30);
		c_wait(1);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_beach_sit_down);
		c_animate(0, 2, 0.2);
		c_wait(2);
		c_sound_play(snd_noise);
		c_sel(su);
		c_sprite(spr_susie_beach_sit);
		c_sel(no);
		c_walkdirect_wait(357, 97, 10);
		c_autowalk(0);
		c_sprite(spr_noelle_beach_sit);
		c_halt();
		c_animate(0, 1, 0.2);
		c_wait(2);
		c_sound_play(snd_noise);
		c_wait(30);
		c_var_instance(id, "ocean_sound_stop", true);
		c_wait(30);
		c_mus2("initloop", "festival_after.ogg", 0);
		c_mus2("volume", 0, 0);
		c_mus2("volume", 1, 90);
		c_sel(su);
		c_sprite(spr_susie_beach_sit_head_down);
		c_wait(15);
		c_speaker("susie");
		c_msgsetloc(0, "\\EA* Man^1, today was.../", "obj_ch5_LW20_slash_Step_0_gml_657_0");
		c_msgnextloc("\\Eu* ..^1. probably one of the best days ever./", "obj_ch5_LW20_slash_Step_0_gml_658_0");
		c_facenext("noelle", "4");
		c_msgnextloc("\\E4* Faha^1! Susie^1, you just said that exact same thing./", "obj_ch5_LW20_slash_Step_0_gml_660_0");
		c_facenext("susie", "o");
		c_msgnextloc("\\Eo* Yeah^1, but I just..^1. keep thinking it over and over./", "obj_ch5_LW20_slash_Step_0_gml_662_0");
		c_facenext("noelle", "Q");
		c_msgnextloc("\\EQ* ..^1. me too./%", "obj_ch5_LW20_slash_Step_0_gml_664_0");
		c_talk();
		c_wait_box(3);
		c_sel(no);
		c_sprite(spr_noelle_beach_sit_laugh);
		c_imagespeed(0.2);
		c_wait_box(5);
		c_sel(no);
		c_sprite(spr_noelle_beach_sit);
		c_imageindex(1);
		c_imagespeed(0);
		c_wait_talk();
		c_sel(su);
		c_sprite(spr_susie_beach_sit);
		c_sel(su);
		c_sprite(spr_susie_walk_right_lw);
		c_snd_play(snd_noise);
		c_wait(15);
		c_sel(su);
		c_imagespeed(0.2);
		c_walkdirect_speed_wait(394, 100, 2);
		c_wait(1);
		c_sound_play_x(snd_splash, 1, 0.8);
		c_sprite(spr_susie_water_walk_right);
		c_addxy(0, 6);
		c_sel(no);
		c_sprite(spr_noelle_beach_sit_neutral);
		c_emote("!", 30);
		c_sel(su);
		c_walkdirect_speed_wait(450, 106, 2);
		c_halt();
		c_sel(no);
		c_sprite(spr_noelle_beach_sit_laugh);
		c_imagespeed(0.2);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E8* S..^1. Susie!^1? What are you doing!^1? Faha!/", "obj_ch5_LW20_slash_Step_0_gml_696_0");
		c_facenext("susie", "2");
		c_msgnextloc("\\E2* The water's nice./", "obj_ch5_LW20_slash_Step_0_gml_698_0");
		c_facenext("noelle", "3");
		c_msgnextloc("\\E3* But..^1. but your shoes..^1. aren't they gonna get.../", "obj_ch5_LW20_slash_Step_0_gml_700_0");
		c_facenext("susie", "1");
		c_msgnextloc("\\E1* Noelle./", "obj_ch5_LW20_slash_Step_0_gml_702_0");
		c_msgnextloc("\\E2* Don't you wanna do something crazy?/%", "obj_ch5_LW20_slash_Step_0_gml_703_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_beach_sit);
		c_imageindex(1);
		c_imagespeed(0);
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_beach_sit_neutral_look_down);
		c_halt();
		c_wait_box(6);
		c_sel(su);
		c_sprite(spr_susie_water_walk_right);
		c_sel(no);
		c_sprite(spr_noelle_beach_sit_neutral);
		c_wait_box(7);
		c_sel(su);
		c_sprite(spr_susie_water_walk_left);
		c_sel(no);
		c_halt();
		c_sprite(spr_noelle_beach_sit);
		c_imageindex(1);
		c_wait_talk();
		c_sel(no);
		c_halt();
		c_sprite(spr_noelle_beach_sit);
		c_imageindex(1);
		c_sel(su);
		c_sprite(spr_susie_water_walk_left);
		c_wait(15);
		c_sel(su);
		c_imagespeed(0.2);
		c_walkdirect_speed_wait(394, 106, 2);
		c_wait(1);
		c_sound_play_x(snd_splash, 1, 0.6);
		c_sprite(spr_susie_walk_left_lw);
		c_addxy(0, -7);
		c_walkdirect_speed_wait(377, 99, 2);
		c_halt();
		c_wait(5);
		c_sel(su);
		c_visible(0);
		c_sel(no);
		c_sprite(spr_susie_noelle_water_approach);
		c_wait(5);
		c_sel(no);
		c_sprite(spr_susie_noelle_water_offer_hand);
		c_halt();
		c_speaker("susie");
		c_msgsetloc(0, "\\E8* Then c'mon^1. Let's take the first step./", "obj_ch5_LW20_slash_Step_0_gml_755_0");
		c_facenext("noelle", "2");
		c_msgnextloc("\\E2* I.../", "obj_ch5_LW20_slash_Step_0_gml_757_0");
		c_msgnextloc("\\E6* Okay./%", "obj_ch5_LW20_slash_Step_0_gml_758_0");
		c_talk_wait();
		c_wait(5);
		c_sprite(spr_susie_noelle_water_help_stand);
		c_animate(0, 3, 0.2);
		c_wait(20);
		c_sprite(spr_susie_noelle_water_take_hand);
		c_halt();
		c_wait(5);
		c_sprite(spr_susie_noelle_water_both_hands);
		c_wait(5);
		c_sprite(spr_susie_noelle_water_walk_backwards);
		c_imagespeed(0.2);
		c_walkdirect_speed_wait(368, 97, 1);
		c_sound_play_x(snd_splash, 1, 0.8);
		c_sprite(spr_susie_noelle_water_walk_in_water);
		c_walkdirect_speed_wait(382, 97, 1);
		c_imagespeed(0);
		c_imageindex(1);
		c_wait(5);
		c_sprite(spr_susie_noelle_water_hesitate);
		c_wait(30);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E6* Umm^1, I could go get my swimming suit really fast.../", "obj_ch5_LW20_slash_Step_0_gml_794_0");
		c_facenext("susie", "9");
		c_msgnextloc("\\E9* Nah^1, this'll be faster./%", "obj_ch5_LW20_slash_Step_0_gml_796_0");
		c_talk_wait();
		c_sel(no);
		c_sprite(spr_noelle_walk_right_lw_neutral);
		c_addxy(-1, 0);
		c_sel(su);
		c_sprite(spr_susie_water_walk_leftB);
		c_setxy(402, 100);
		c_visible(1);
		c_wait(5);
		c_imagespeed(0.2);
		c_walkdirect_speed_wait(392, 100, 2);
		c_sound_play_x(snd_splash, 1, 0.6);
		c_sprite(spr_susie_walk_left_lw);
		c_walkdirect_speed_wait(366, 100, 2);
		c_sprite(spr_susie_noelle_before_lift);
		c_halt();
		c_sel(no);
		c_visible(0);
		c_wait(15);
		c_sel(su);
		c_sound_play(snd_wing);
		c_sprite(spr_susie_noelle_lift);
		c_animate(0, 4, 0.3);
		c_wait(16);
		c_sprite(spr_susie_noelle_lift_flail);
		c_imagespeed(0.3);
		c_wait(30);
		c_sprite(spr_susie_noelle_lift_flail_settle);
		c_halt();
		c_animate(0, 2, 0.3);
		c_wait(20);
		c_sprite(spr_susie_noelle_lift_flail_stop);
		c_var_instance(id, "face_extended", 1);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E6* S..^1. Susie!?/", "obj_ch5_LW20_slash_Step_0_gml_845_0");
		c_msgnextloc("\\E5* H-Hey^1, you can't just suddenly.../", "obj_ch5_LW20_slash_Step_0_gml_846_0");
		c_facenext("susie", "Q");
		c_msgnextloc("\\EQ* What^1, want me to put you down?/", "obj_ch5_LW20_slash_Step_0_gml_848_0");
		c_facenext("noelle", "0");
		c_msgnextloc("\\E0* ..^1. I..^1. didn't say that./%", "obj_ch5_LW20_slash_Step_0_gml_850_0");
		c_talk();
		c_wait_box(5);
		c_sprite(spr_susie_noelle_lift_adjust_smile);
		c_wait_talk();
		c_sprite(spr_susie_noelle_lift_walk_right);
		c_imagespeed(0.2);
		c_walkdirect_speed_wait(398, 100, 1);
		c_wait(1);
		c_sound_play_x(snd_splash, 1, 0.8);
		c_sprite(spr_susie_noelle_lift_walk_water_right);
		water_y_offset = 6;
		c_addxy(0, water_y_offset);
		c_walkdirect_speed_wait(468, 100 + water_y_offset, 1);
		c_halt();
		c_speaker("noelle");
		c_msgsetloc(0, "\\E3* Don't trip.../", "obj_ch5_LW20_slash_Step_0_gml_868_0");
		c_facenext("susie", "o");
		c_msgnextloc("\\Eo* Well^1, you gotta hold on tight^1, then./%", "obj_ch5_LW20_slash_Step_0_gml_870_0");
		c_talk();
		c_wait_box(2);
		c_sprite(spr_susie_noelle_lift_head_turn_look);
		c_wait_talk();
		c_wait(30);
		c_sprite(spr_susie_noelle_lift_head_turn_look_down);
		c_speaker("susie");
		c_msgsetloc(0, "\\Eu* It's..^1. nice./", "obj_ch5_LW20_slash_Step_0_gml_876_0");
		c_facenext("noelle", "0");
		c_msgnextloc("\\E0* .../", "obj_ch5_LW20_slash_Step_0_gml_878_0");
		c_msgnextloc("\\E0* ..^1. yeah./%", "obj_ch5_LW20_slash_Step_0_gml_879_0");
		c_talk();
		c_wait_box(2);
		c_sprite(spr_susie_noelle_lift_close_eyes);
		c_halt();
		c_wait_talk();
		c_wait(60);
	}

	c_sprite(spr_susie_noelle_lift_head_turn);

	if (failed_w) {
		c_customfunc(function() {
			face_extended = 1;
		});
	}

	c_speaker("susie");
	c_msgsetloc(0, "\\Eu* I thought it was one of the best days ever.../", "obj_ch5_LW20_slash_Step_0_gml_889_0");
	c_msgnextloc("\\Eo* But^1, I guess it's still getting better./", "obj_ch5_LW20_slash_Step_0_gml_890_0");
	c_facenext("noelle", "A");
	c_msgnextloc("\\EA* .../", "obj_ch5_LW20_slash_Step_0_gml_892_0");
	c_facenext("susie", "w");
	c_msgnextloc("\\Ew* ..^1. Noelle?/%", "obj_ch5_LW20_slash_Step_0_gml_894_0");
	c_talk();
	c_wait_box(1);
	c_sprite(spr_susie_noelle_lift_head_turn_look_down);
	c_wait_box(5);
	c_sprite(spr_susie_noelle_lift_head_turn_look);
	c_wait_talk();

	if (failed_w) {
		c_customfunc(function() {
			show_nothing_overlay();
		});
		c_sel(su);
		c_sprite(spr_susie_noelle_lift_look_down);
		c_customfunc(function() {
			show_nothing_text();
		});
		c_wait_if(id, "w_nothing_active", "=", false);
		c_customfunc(function() {
			with (w_nothing)
				hide_overlay();
		});
	} else {
		c_wait(15);
		c_sprite(spr_susie_noelle_lift_close_eyes);
		c_halt();
		c_speaker("noelle");
		c_msgsetloc(0, "\\E0* Sorry..^1. I was..^1. listening to your heart beating./", "obj_ch5_LW20_slash_Step_0_gml_930_0");
		c_facenext("susie", "u");
		c_msgnextloc("\\Eu* Heh..^1. I can feel yours..^1. too./%", "obj_ch5_LW20_slash_Step_0_gml_932_0");
		c_talk();
		c_wait_box(2);
		c_sprite(spr_susie_noelle_lift_head_turn_look_down);
		c_wait_talk();
		c_snd_play(snd_churchbell);
		c_sprite(spr_susie_noelle_lift_look);
		c_wait(120);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E8* ..^1. they're going to crown the Festival King and Queen./", "obj_ch5_LW20_slash_Step_0_gml_948_0");
		c_facenext("susie", "0");
		c_msgnextloc("\\E0* ..^1. huh./%", "obj_ch5_LW20_slash_Step_0_gml_950_0");
		c_talk_wait();
		c_wait(30);
		c_sprite(spr_susie_noelle_lift_head_turn_look);
		c_speaker("susie");
		c_msgsetloc(0, "\\Eo* You wanna just stay here?/", "obj_ch5_LW20_slash_Step_0_gml_959_0");
		c_facenext("noelle", "1");
		c_msgnextloc("\\E1* ..^1. yeah^1. I do./", "obj_ch5_LW20_slash_Step_0_gml_961_0");
		c_msgnextloc("\\E7* Actually..^1. can I say something weird?/", "obj_ch5_LW20_slash_Step_0_gml_962_0");
		c_facenext("susie", "9");
		c_msgnextloc("\\E9* Always./", "obj_ch5_LW20_slash_Step_0_gml_964_0");
		c_facenext("noelle", "7");
		c_msgnextloc("\\E7* For a long time I.../", "obj_ch5_LW20_slash_Step_0_gml_966_0");
		c_msgnextloc("\\E7* I've actually been thinking about.../", "obj_ch5_LW20_slash_Step_0_gml_967_0");
		c_msgnextloc("\\EA* What would happen..^1. if I left./%", "obj_ch5_LW20_slash_Step_0_gml_968_0");
		c_talk();
		c_wait_box(2);
		c_sprite(spr_susie_noelle_lift_look_smile);
		c_wait_box(3);
		c_sprite(spr_susie_noelle_lift_close_eyes);
		c_wait_box(5);
		c_sprite(spr_susie_noelle_lift_look);
		c_wait_box(7);
		c_sprite(spr_susie_noelle_lift_close_eyes);
		c_wait_box(9);
		c_sprite(spr_susie_noelle_lift_close_eyes_neutral);
		c_wait_talk();
		c_wait(15);
	}

	c_speaker("susie");
	c_msgsetloc(0, "\\ER* ..^1. you mean^1, like ran away from home...?/", "obj_ch5_LW20_slash_Step_0_gml_986_0");
	var nextChar = failed_w ? "A" : "8";
	c_facenext("noelle", nextChar);
	c_msgnextloc("\\E8* I guess.../", "obj_ch5_LW20_slash_Step_0_gml_988_0");

	if (failed_w) {
		c_customfunc(function() {
			global.msg[global.msgno] = string_replace(global.msg[global.msgno], "\\E8", "\\EA");
		});
	}

	c_msgnextloc("\\EA* But^1, I'm too weak to do that./%", "obj_ch5_LW20_slash_Step_0_gml_989_0");
	c_talk();
	c_wait_box(2);

	if (!failed_w)
		c_sprite(spr_susie_noelle_lift_look_neutral);

	c_wait_box(3);
	c_sprite(spr_susie_noelle_lift_close_eyes_neutral);
	c_wait_talk();

	if (failed_w) {
		c_customfunc(function() {
			show_nothing_overlay();
		});
		c_pannable(1);
		c_pan(20, cameray(), 1);
		c_sel(no);
		c_sprite(spr_noelle_tired_fallen_phone_answer);
		c_setxy(243, 99);
		c_visible(1);
		c_sel(su);
		c_autowalk(1);
		c_facing("l");
		c_setxy(60, 102);
		c_visible(0);
		c_wait(1);
		c_customfunc(function() {
			show_nothing_text();
		});
		c_wait_if(id, "w_nothing_active", "=", false);
		c_customfunc(function() {
			with (w_nothing)
				hide_overlay();
		});
	} else {
		c_wait(15);
		c_sprite(spr_susie_noelle_lift_look_neutral);
		c_speaker("susie");
		c_msgsetloc(0, "\\Ew* You're not weak at all!/", "obj_ch5_LW20_slash_Step_0_gml_1030_0");
		c_msgnextloc("\\En* You have so much going on..^1. I could.../", "obj_ch5_LW20_slash_Step_0_gml_1031_0");
		c_msgnextloc("\\Eu* I could never do what you do./", "obj_ch5_LW20_slash_Step_0_gml_1032_0");
		c_msgnextloc("\\ET* I mean^1, the only reason I'm here now^1, is 'cause.../", "obj_ch5_LW20_slash_Step_0_gml_1033_0");
		c_facenext("noelle", "8");
		c_msgnextloc("\\E8* ...?/", "obj_ch5_LW20_slash_Step_0_gml_1035_0");
		c_facenext("susie", "u");
		c_msgnextloc("\\Eu* ..^1. you were saying?/", "obj_ch5_LW20_slash_Step_0_gml_1037_0");
		c_facenext("noelle", "7");
		c_msgnextloc("\\E7* Right^1. Um.../%", "obj_ch5_LW20_slash_Step_0_gml_1039_0");
		c_talk();
		c_wait_box(5);
		c_sprite(spr_susie_noelle_lift_walk_water_right);
		c_wait_box(7);
		c_sprite(spr_susie_noelle_lift_head_turn_look);
		c_wait_box(9);
		c_sprite(spr_susie_noelle_lift_look_down_neutral);
		c_wait_talk();
		c_wait(30);
		c_sprite(spr_susie_noelle_lift_look_smile);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E1* If^1, being here can be like this.../", "obj_ch5_LW20_slash_Step_0_gml_1056_0");
		c_msgnextloc("\\E0* I..^1. don't want to run away anymore./", "obj_ch5_LW20_slash_Step_0_gml_1057_0");
		c_facenext("susie", "u");
		c_msgnextloc("\\Eu* .../", "obj_ch5_LW20_slash_Step_0_gml_1059_0");
		c_msgnextloc("\\EV* Then I.../", "obj_ch5_LW20_slash_Step_0_gml_1060_0");
		c_msgnextloc("\\Ex* I want to make it like this^1, for you./", "obj_ch5_LW20_slash_Step_0_gml_1061_0");
		c_msgnextloc("\\Eu* ..^1. as much as I can./", "obj_ch5_LW20_slash_Step_0_gml_1062_0");
		c_facenext("noelle", "2");
		c_msgnextloc("\\E2* ..^1. Susie.../", "obj_ch5_LW20_slash_Step_0_gml_1064_0");
		c_facenext("susie", "x");
		c_msgnextloc("\\Ex* .../%", "obj_ch5_LW20_slash_Step_0_gml_1066_0");
		c_talk();
		c_wait_box(1);
		c_sprite(spr_susie_noelle_lift_close_eyes);
		c_wait_box(4);
		c_sprite(spr_susie_noelle_lift_look);
		c_wait_box(5);
		c_sprite(spr_susie_noelle_lift_head_turn_look);
		c_wait_box(6);
		c_sprite(spr_susie_noelle_lift_head_turn_look_down);
		c_wait_box(8);
		c_sprite(spr_susie_noelle_lift_head_turn_look);
		c_wait_talk();
		c_wait(30);
		c_sprite(spr_susie_noelle_lift_walk_water_right);
		c_speaker("susie");
		c_msgsetloc(0, "\\EM* But also^1, I'm hungry./", "obj_ch5_LW20_slash_Step_0_gml_1092_0");
		c_facenext("noelle", "3");
		c_msgnextloc("\\E3* Okay^1, faha^1! We can go back!/%", "obj_ch5_LW20_slash_Step_0_gml_1094_0");
		c_talk();
		c_wait_box(2);
		c_sprite(spr_susie_noelle_lift_close_eyes);
		c_wait_talk();
		c_wait(15);
		c_sound_play_x(snd_splash, 1, 0.8);
		c_sprite(spr_susie_noelle_lift_walk_water_left);
		c_addxy(2, 0);
		c_wait(30);
		c_imagespeed(0.2);
		c_walkdirect_wait(420, 100 + water_y_offset, 60);
		c_sound_play_x(snd_splash, 1, 0.8);
		c_sound_play_x(snd_grab, 1, 1.5);
		c_sprite(spr_susie_noelle_lift_trip);
		c_speaker("susie");
		c_msgsetloc(0, "\\E6* Wh-whoops!!/", "obj_ch5_LW20_slash_Step_0_gml_1120_0");
		c_facenext("noelle", "6");
		c_msgnextloc("\\E6* Aaaaaahhh!!/%", "obj_ch5_LW20_slash_Step_0_gml_1122_0");
		c_talk_wait();
		c_sprite(spr_susie_noelle_lift_mad);
		c_halt();
		var small_text_a = stringsetloc("Susie!!!", "obj_ch5_LW20_slash_Step_0_gml_1135_0");
		var small_text_b = stringsetloc("SUSIE!!!!!", "obj_ch5_LW20_slash_Step_0_gml_1136_0");
		var sf = {
			x: 470,
			y: 234
		};

		if (global.lang == "ja") {
			sf = {
				x: 350,
				y: 233
			};
		}

		scr_smallface(0, 4213, 5, sf.x, sf.y, small_text_a);
		sf = {
			x: 470,
			y: 234
		};

		if (global.lang == "ja") {
			sf = {
				x: 422,
				y: 233
			};
		}

		scr_smallface(1, 4213, 3, sf.x, sf.y, small_text_b);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Heheheh^1, gotcha.\\f0/", "obj_ch5_LW20_slash_Step_0_gml_1133_0");
		c_msgnextloc("\\Eo* Just wanted to see if I could make your heart beat any faster.\\f1/%", "obj_ch5_LW20_slash_Step_0_gml_1134_0");
		c_talk();
		c_wait_box(1);
		c_sprite(spr_susie_noelle_lift_bop);
		c_imagespeed(0.2);
		c_wait_talk();
		c_pan(120, cameray(), 60);
		c_sprite(spr_susie_noelle_lift_walk_water_left);
		c_walkdirect_speed_wait(396, 100 + water_y_offset, 2);
		c_wait(1);
		c_sound_play_x(snd_splash, 1, 0.6);
		c_sprite(spr_susie_noelle_lift_walk_left);
		c_addxy(0, -water_y_offset);
		c_walkdirect_speed_wait(280, 100, 2);
		c_halt();
		c_wait(15);
		c_sprite(spr_susie_noelle_put_down);
		c_halt();
		c_wait(4);
		c_imageindex(1);
		c_wait(4);
		c_imageindex(2);
		c_wait(4);
		c_imageindex(3);
		c_sound_play(snd_bump);
		c_wait(4);
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_imageindex(0);
		c_setxy(282, 102);
		c_sel(no);
		c_autowalk(1);
		c_facing("l");
		c_setxy(272, 99);
		c_visible(1);
		c_walk("l", 2, 8);
		c_delayfacing(9, "r");
		c_wait(60);
		c_sel(no);
		c_sprite(spr_noelle_blush_head_down);
		c_sel(su);
		c_sprite(spr_susie_head_down_blush);
		c_var_instance(id, "face_extended", 0);
		c_wait(30);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E6* Back to normal^1, I guess./", "obj_ch5_LW20_slash_Step_0_gml_1190_0");
		c_facenext("susie", "u");
		c_msgnextloc("\\Eu* Yeah^1, back to normal.../%", "obj_ch5_LW20_slash_Step_0_gml_1192_0");
		c_talk_wait();
		c_speaker("susie");
		c_msgsetloc(0, "\\Eu* Noelle^1, I...%%", "obj_ch5_LW20_slash_Step_0_gml_1197_0");
		c_talk_wait();
		c_sound_play(snd_phone);
		c_wait(5);
		c_sel(no);
		c_emote("!", 30);
		c_sprite(spr_noelle_phone_ring);
		c_sel(su);
		c_emote("!", 30);
		c_autowalk(0);
		c_sprite(spr_susie_walk_left_lw_unhappy);
		c_wait(30);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E5* .../", "obj_ch5_LW20_slash_Step_0_gml_1215_0");
		c_facenext("susie", "N");
		c_msgnextloc("\\EN* Here^1, let me get that./", "obj_ch5_LW20_slash_Step_0_gml_1217_0");
		c_facenext("noelle", "W");
		c_msgnextloc("\\EW* No^1, I..^1. I'll do it./%", "obj_ch5_LW20_slash_Step_0_gml_1219_0");
		c_talk();
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_sad_head_down);
		c_wait_talk();
		c_wait(15);
		c_sel(no);
		c_facing("u");
		c_wait(30);
		c_autowalk(0);
		c_sprite(spr_noelle_phone_answer_up);
		c_halt();
		c_wait(15);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E4* Mom?/", "obj_ch5_LW20_slash_Step_0_gml_1241_0");
		c_msgnextloc("\\E8* No..^1. no^1, I can't go over there right now./", "obj_ch5_LW20_slash_Step_0_gml_1242_0");
		c_msgnextloc("\\E4* I'm with Susie^1. And^1, I don't know if you get it^1, but.../%", "obj_ch5_LW20_slash_Step_0_gml_1243_0");
		c_talk();
		c_wait_box(1);
		c_imageindex(1);
		c_wait_talk();
		c_sel(no);
		c_imageindex(0);
		c_var_instance(id, "face_extended", 1);
		c_wait(15);
		c_msgsetloc(0, "\\EC* I REALLY like her./", "obj_ch5_LW20_slash_Step_0_gml_1247_0");
		c_msgnextloc("\\EF* So..^1. I can't talk right now^1, okay?/%", "obj_ch5_LW20_slash_Step_0_gml_1248_0");
		c_talk();
		c_sel(su);
		c_sprite(spr_susie_surprised_left_lw);
		c_wait_box(1);
		c_sel(su);
		c_sprite(spr_susie_head_down_blush);
		c_sel(no);
		c_imageindex(1);
		c_wait_talk();
		c_sel(no);
		c_autowalk(0);
		c_snd_play(snd_noise);
		c_var_lerp("image_index", 2, 8, 30);
		c_wait(30);
		c_halt();
		c_wait(6);
		c_sel(no);
		c_sprite(spr_noelle_blush_look_down);
		c_halt();
		c_wait(30);
		c_sel(no);
		c_sprite(spr_noelle_blush_right);
		c_halt();
		c_speaker("susie");
		c_msgsetloc(0, "\\Ew* ..^1. you^1, uh..^1. really like me^1, huh?/", "obj_ch5_LW20_slash_Step_0_gml_1277_0");
		c_facenext("noelle", "E");
		c_msgnextloc("\\EE* ..^1. yeah./%", "obj_ch5_LW20_slash_Step_0_gml_1279_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_blush_head_down_smile);
		c_wait_talk();
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw_unhappy);
		c_imagespeed(0.2);
		c_walkdirect(263, 102, 8);
		c_delaycmd(9, "imagespeed", 0);
		c_delaycmd(9, "imageindex", 0);
		c_sel(no);
		c_autowalk(0);
		c_sprite(spr_noelle_blush_walk_backwards);
		c_walkdirect(243, 99, 4);
		c_imageindex(0);
		c_wait(2);
		c_imageindex(1);
		c_wait(2);
		c_imageindex(2);
		c_halt();
		c_sprite(spr_noelle_blush_right);
		c_speaker("susie");
		c_msgsetloc(0, "\\Eu* Look^1, I.../%", "obj_ch5_LW20_slash_Step_0_gml_1309_0");
		c_talk_wait();
		c_wait(30);
		c_sel(no);
		c_sprite(spr_noelle_susie_shoulder);
		c_animate(0, 3, 0.2);
		c_sel(su);
		c_visible(0);
		c_wait(18);
		c_sound_play(snd_bump);
		c_wait(50);
		c_sel(no);
		c_sprite(spr_noelle_susie_shoulder_blush);
		c_halt();
		c_speaker("susie");
		c_msgsetloc(0, "\\Ex* I like you too^1, OK?/", "obj_ch5_LW20_slash_Step_0_gml_1329_0");
		c_msgnextloc("\\Eu* Whatever way you meant you like me^1, I like you too./", "obj_ch5_LW20_slash_Step_0_gml_1330_0");
		c_msgnextloc("\\Eu* It's just.../", "obj_ch5_LW20_slash_Step_0_gml_1331_0");
		c_msgnextloc("\\Ex* Being with you.../", "obj_ch5_LW20_slash_Step_0_gml_1332_0");
		c_msgnextloc("\\Eu* Makes my days better./", "obj_ch5_LW20_slash_Step_0_gml_1333_0");
		c_msgnextloc("\\Eo* Makes 'em..^1. some of the best days I can have./%", "obj_ch5_LW20_slash_Step_0_gml_1334_0");
		c_talk_wait();
		c_sel(no);
		c_sprite(spr_noelle_blush_head_down);
		c_sound_play(snd_noise);
		c_sel(su);
		c_sprite(spr_susie_head_down_walk_backwards);
		c_visible(1);
		c_autowalk(0);
		c_walk("r", 2, 8);
		c_imageindex(0);
		c_wait(4);
		c_imageindex(1);
		c_wait(4);
		c_imageindex(2);
		c_halt();
		c_wait(60);
		c_speaker("noelle");
		c_msgsetloc(0, "\\EF* Well.../%", "obj_ch5_LW20_slash_Step_0_gml_1357_0");
		c_talk_wait();
		c_wait(15);
		c_sel(no);
		c_sprite(spr_noelle_head_down);
		c_halt();
		c_speaker("noelle");
		c_msgsetloc(0, "\\EE* I really really REALLY like you./", "obj_ch5_LW20_slash_Step_0_gml_1367_0");
		c_msgnextloc("\\EB* And I have..^1. for a long time./%", "obj_ch5_LW20_slash_Step_0_gml_1368_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_sprite(spr_susie_surprised_left_blush_lw);
		c_sel(no);
		c_imageindex(1);
		c_wait_talk();
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\Ew* .../", "obj_ch5_LW20_slash_Step_0_gml_1380_0");
		c_msgnextloc("\\Ew* Like^1, even when I was a jerk!?/", "obj_ch5_LW20_slash_Step_0_gml_1381_0");
		c_facenext("noelle", "D");
		c_msgnextloc("\\ED* FAHAHA!^1! Umm^1, yes^1, but.../", "obj_ch5_LW20_slash_Step_0_gml_1383_0");
		c_msgnextloc("\\EE* I..^1. like you more now!/", "obj_ch5_LW20_slash_Step_0_gml_1384_0");
		c_msgnextloc("\\EB* Everything I learn about you.../%", "obj_ch5_LW20_slash_Step_0_gml_1385_0");
		c_talk();
		c_wait_box(3);
		c_sel(no);
		c_sprite(spr_noelle_laugh_right_blush);
		c_imagespeed(0.2);
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_blush_smile_head_down);
		c_halt();
		c_wait_talk();
		c_wait(30);
		c_sel(no);
		c_imageindex(1);
		c_speaker("noelle");
		c_msgsetloc(0, "\\EF* ..^1. just makes me like you more./", "obj_ch5_LW20_slash_Step_0_gml_1412_0");
		c_facenext("susie", "o");
		c_msgnextloc("\\Eo* ..^1. same..^1. back to you./", "obj_ch5_LW20_slash_Step_0_gml_1414_0");
		c_msgnextloc("\\Eu* Actually^1, there's..^1. something I really want to tell you./%", "obj_ch5_LW20_slash_Step_0_gml_1415_0");
		c_talk();
		c_wait_box(2);
		c_sel(su);
		c_sprite(spr_susie_head_down_blush_super);
		c_wait_box(3);
		c_sel(su);
		c_sprite(spr_susie_head_down_walk_backwards);
		c_wait_talk();
		c_wait(30);
		c_sel(no);
		c_sprite(spr_noelle_blush_right);
		c_halt();
		c_sel(su);
		c_sprite(spr_susie_walk_back_arm_lw_left);
		c_speaker("susie");
		c_msgsetloc(0, "\\Eo* But^1, uhh^1, could I get some more ice cream^1, first?/", "obj_ch5_LW20_slash_Step_0_gml_1435_0");
		c_facenext("noelle", "D");
		c_msgnextloc("\\ED* Fahaha^1! Okay!/", "obj_ch5_LW20_slash_Step_0_gml_1437_0");
		c_facenext("susie", "o");
		c_msgnextloc("\\Eo* Wait here^1, k?/%", "obj_ch5_LW20_slash_Step_0_gml_1439_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_sprite(spr_noelle_laugh_right);
		c_imagespeed(0.2);
		c_sel(su);
		c_facing("l");
		c_wait_box(4);
		c_sel(no);
		c_facing("r");
		c_halt();
		c_wait_talk();
		c_mus2("volume", 0, 150);
		c_sel(su);
		c_autowalk(1);
		c_facing("l");
		c_walkdirect_wait(60, 102, 40);
		c_wait(30);
		c_sel(su);
		c_visible(0);
		c_sel(no);
		c_autowalk(0);
		c_sprite(spr_noelle_tired_fall);
		c_imageindex(0);
		c_animate(0, 3, 0.2);
		c_wait(6);
		c_sound_play(snd_wing);
		c_shakeobj();
		c_wait(30);
		c_speaker("noelle");
		c_msgsetloc(0, "\\ED* Holy cheese and crackers.../", "obj_ch5_LW20_slash_Step_0_gml_1483_0");
		c_msgnextloc("\\EE* I almost thought I might pass out for a second.../%", "obj_ch5_LW20_slash_Step_0_gml_1484_0");
		c_talk();
		c_wait_box(1);
		c_sel(no);
		c_imageindex(4);
		c_wait_talk();
		c_wait(30);
		c_pan(20, cameray(), 60);
		c_wait(60);
		c_wait(30);
		c_sound_play(snd_noise);
		c_sel(kr);
		c_shakeobj();
		c_sel(no);
		c_sprite(spr_noelle_tired_fallen_notice);
		c_emote("!", 30);
		c_var_instance(id, "face_extended", 0);
		c_wait(30);
		c_msgside("top");
		c_speaker("noelle");
		c_msgsetloc(0, "\\EE* K-Kris!?/", "obj_ch5_LW20_slash_Step_0_gml_1514_0");
		c_msgnextloc("\\EI* Faha^1, I forgot you were..^1. umm^1, still here!/", "obj_ch5_LW20_slash_Step_0_gml_1515_0");
		c_msgnextloc("\\EH* How much of that^1, did you^1, um^1, hear...?/%", "obj_ch5_LW20_slash_Step_0_gml_1516_0");
		c_talk_wait();
		c_customfunc(function() {
			scr_script_repeat(function() {
				snd_play_x(snd_phone, 0.6, 1);
			}, -1, 60);
		});
		c_sel(no);
		c_sprite(spr_noelle_tired_fallen_phone_ring);
		c_emote("!", 30);
		c_wait(30);
		c_speaker("noelle");
		c_msgsetloc(0, "\\EB* Mom AGAIN!?/%", "obj_ch5_LW20_slash_Step_0_gml_1529_0");
		c_talk_wait();
		c_sound_play(snd_noise);
		c_customfunc(function() {
			scr_script_repeat_stop();
		});
		c_sprite(spr_noelle_tired_fallen_phone_answer);
		c_imagespeed(0.2);
		c_speaker("noelle");
		c_fefc(0, 0);
		c_msgsetloc(0, "\\Ef* Listen^1, I TOLD you not to call me anymore!!/", "obj_ch5_LW20_slash_Step_0_gml_1540_0");
		c_msgnextloc("\\Ef* I'm.../%", "obj_ch5_LW20_slash_Step_0_gml_1541_0");
		c_talk_wait();
	}

	c_sel(no);
	c_halt();
	c_emote("!", 30);
	c_wait(60);
	c_sprite(spr_noelle_tired_fallen_phone_head_down);
	c_speaker("noelle");
	c_fefc(0, 0);
	c_msgsetloc(0, "\\EB* What?/", "obj_ch5_LW20_slash_Step_0_gml_1556_0");
	c_msgnextloc("\\EC* It's..^1. you were calling about.../", "obj_ch5_LW20_slash_Step_0_gml_1557_0");
	c_msgnextloc("\\E7* Dad...?/%", "obj_ch5_LW20_slash_Step_0_gml_1558_0");
	c_talk_wait();

	if (failed_w) {
		c_customfunc(function() {
			show_nothing_overlay();
		});
		c_pannable(1);
		c_pan(0, cameray(), 1);
		c_sel(no);
		c_visible(0);
		c_customfunc(function() {
			if (scr_flag_get(1324) != 2)
				scr_flag_set(1324, 2);
		});
		c_wait(1);
		c_customfunc(function() {
			w_nothing_active = true;

			with (w_nothing)
				show_text_final();
		});
		c_wait_if(id, "w_nothing_active", "=", false);
		c_var_instance(blackall, "visible", 1);
		c_var_instance(blackall, "image_alpha", 1);
		c_customfunc(function() {
			with (w_nothing)
				hide_overlay();
		});
		c_wait(150);
		c_lerp_var_instance(blackall, "image_alpha", 1, 0, 90);
		c_wait(90);
		c_wait(90);
		c_sel(su);
		c_autowalk(0);
		c_autodepth(0);
		c_sprite(spr_susie_walk_ice_cream_right);
		c_setxy(-80, 86);
		c_visible(1);
		c_imagespeed(0.2);
		c_walkdirect_wait(95, 86, 90);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed);
		c_setxy(100, 86);
		c_halt();
		c_emote("!", 30, -1, 0);
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\ED* Hey^1, you okay?/%", "obj_ch5_LW20_slash_Step_0_gml_1602_0");
		c_talk_wait();
		c_sound_play(snd_noise);
		c_sel(kr);
		c_shakeobj();
		c_wait(30);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_smile);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Phew..^1. wasn't even sure if you were alive for a sec./", "obj_ch5_LW20_slash_Step_0_gml_1608_0");
		c_msgnextloc("\\EN* Me and Noelle..^1. uhh^1, we kind of ended up^1, uh.../", "obj_ch5_LW20_slash_Step_0_gml_1609_0");
		c_msgnextloc("\\Eu* .../", "obj_ch5_LW20_slash_Step_0_gml_1610_0");
		c_msgnextloc("\\Ex* You know where she is?/", "obj_ch5_LW20_slash_Step_0_gml_1611_0");
		c_msgnextloc("\\Eu* I went to get some ice cream for her^1, and she's just.../", "obj_ch5_LW20_slash_Step_0_gml_1612_0");
		c_msgnextloc("\\ER* ..^1. gone./", "obj_ch5_LW20_slash_Step_0_gml_1613_0");
		c_msgnextloc("\\ET* I wanna go look for her^1, but I.../", "obj_ch5_LW20_slash_Step_0_gml_1614_0");
		c_msgnextloc("\\EQ* I dunno^1, you don't need to be here alone^1, right?/%", "obj_ch5_LW20_slash_Step_0_gml_1615_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_look);
		c_wait_box(3);
		c_sel(su);
		c_sprite(spr_susie_walk_ice_cream_left);
		c_wait_box(4);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_look);
		c_wait_box(5);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed);
		c_wait_box(6);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed_look);
		c_wait_box(7);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_grin);
		c_wait_talk();
		c_wait(30);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed);
		c_wait(30);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed_look);
		c_wait(30);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_ice_cream_eat);
		c_imageindex(0);
		c_wait(8);
		c_snd_play(snd_noise);
		c_snd_play(snd_swallow);
		c_imageindex(1);
		c_shakeobj();
		c_wait(16);
		c_sel(su);
		c_sprite(spr_susie_walk_down_lw);
		c_autowalk(1);
		c_walkdirect_wait(49, 86, 30);
		c_walkdirect_wait(49, 137, 20);
		c_var_instance(_table_cover, "visible", 1);
		c_var_instance(_table_cover, "depth", 98190);
		c_walkdirect_wait(66, 137, 20);
		c_facing("r");
		c_wait(15);
		c_speaker("susie");
		c_msgsetloc(0, "\\EN* .../", "obj_ch5_LW20_slash_Step_0_gml_1616_0");
		c_msgnextloc("\\E2* Get up./%", "obj_ch5_LW20_slash_Step_0_gml_1617_0");
		c_talk_wait();
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_kris_peel);
		c_var_instance(_table_cover, "y", 177);
		c_var_instance(_table_cover, "depth", 98170);
		c_sel(kr);
		c_visible(0);
		c_sel(su);
		c_var_lerp("image_index", 0, 5, 20);
		c_wait_if(su_actor, "image_index", ">=", 1);
		c_snd_play(snd_reverse_splat);
		c_wait(30);
		c_var_instance(_table_cover, "visible", 0);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_walk_right_lw);
		c_imagespeed(0.2);
		c_walkdirect(33, 137, 30);
		c_delaycmd(31, "imagespeed", 0);
		c_delaycmd(31, "imageindex", 0);
		c_sel(kr);
		c_autowalk(0);
		c_sprite(spr_kris_table_look_up);
		c_imageindex(4);
		c_visible(1);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Let's go./%", "obj_ch5_LW20_slash_Step_0_gml_1623_0");
		c_talk_wait();
		c_sel(kr);
		c_sound_play(snd_wing);
		c_autowalk(1);
		c_facing("l");
		c_setxy(63, 144);
		c_shakeobj();
		c_wait(15);
		c_walkdirect(61, 92, 60);
		c_delayfacing(61, "d");
		c_wait(5);
		c_sel(su);
		c_autowalk(1);
		c_walkdirect_wait(30, 87, 30);
		c_facing("r");
		c_customfunc(function() {
			create_table_colliders();
		});
		c_wait(30);
		c_var_instance(id, "exit_attempt", true);
		c_var_instance(id, "exit_con", 3);
		c_wait(30);
		c_wait_if(id, "exit_attempt", "=", false);
		c_sel(su);
		c_sprite(spr_susie_shocked_lw);
		c_shakeobj();
		c_sel(kr);
		c_autowalk(0);
		c_customfunc(function() {
			kr_actor.sprite_index = exit_fall_sprite;
		});
		c_addxy(0, 4);
		c_snd_play(snd_wing);
		c_var_lerp("image_index", 0, 2, 8);
		c_var_lerp_to("y", 100, 6, 3, "out");
		c_var_lerp_to("x", 60, 6, 3, "out");
		c_wait(6);
		c_snd_play(snd_bump);
		c_shakeobj();
		c_wait(60);
		c_sel(su);
		c_sprite(spr_susie_walk_down_lw_unhappy);
		c_speaker("susie");
		c_msgsetloc(0, "\\EK* OK.../", "obj_ch5_LW20_slash_Step_0_gml_1633_0");
		c_msgnextloc("\\E2* Obviously we need to go Zorgon mode./%", "obj_ch5_LW20_slash_Step_0_gml_1634_0");
		c_talk_wait();
		c_sel(su);
		c_autowalk(1);
		c_walkdirect_wait(62, 80, 16);
		c_facing("d");
		c_wait(30);
		c_sel(kr);
		c_visible(0);
		c_sel(su);
		c_snd_play(snd_noise);
		c_sprite(spr_susie_kris_zorgon_down);
		c_halt();
		c_shakeobj();
		c_wait(15);
		c_customfunc(function() {
			disable_menu();
			enter_zorgon();
		});
		c_wait(30);
		c_wait_if(id, "zorgon_mode", "=", false);
		c_customfunc(function() {
			with (zorgon_controller)
				sprite_index = directional_sprites[1];

			su_actor.x = zorgon_controller.x;
			su_actor.y = zorgon_controller.y;
			kr_actor.x = zorgon_controller.x + 16;
			kr_actor.y = zorgon_controller.y + 6;
		});
		c_wait(6);
		c_sel(su);
		c_sprite(spr_susie_walk_right_lw);
		c_autodepth(0);
		c_depth(98690);
		c_visible(1);
		c_sel(kr);
		c_sprite(spr_krisr);
		c_visible(1);
		c_autowalk(1);
		c_walk("r", 1, 8);
		c_delayfacing(9, "l");
		c_customfunc(function() {
			with (obj_mainchara)
				cutscene = 1;

			enable_menu();

			with (zorgon_controller)
				instance_destroy();
		});
		c_speaker("susie");
		c_msgsetloc(0, "\\EA* K^1, you good yet?/", "obj_ch5_LW20_slash_Step_0_gml_1653_0");
		c_msgnextloc("\\E2* We can go./%", "obj_ch5_LW20_slash_Step_0_gml_1654_0");
		c_talk_wait();
		c_customfunc(function() {
			zorgon_exit_active = true;
			var beach_exit_trigger = instance_create(40, 80, obj_trigger);

			with (beach_exit_trigger) {
				extflag = "beach_exit";
				image_xscale = 2;
				image_yscale = 12;
			}
		});
	} else {
		c_wait(15);
		c_speaker("noelle");
		c_fefc(0, 0);
		c_msgsetloc(0, "* He..^1. he fell down^1? At the Festival?/", "obj_ch5_LW20_slash_Step_0_gml_1690_0");
		c_msgnextloc("* ..^1. n-no^1, you're joking^1, right^1? He's just.../", "obj_ch5_LW20_slash_Step_0_gml_1691_0");
		c_msgnextloc("* .../", "obj_ch5_LW20_slash_Step_0_gml_1692_0");
		c_msgnextloc("* ..^1. I.../", "obj_ch5_LW20_slash_Step_0_gml_1693_0");
		c_msgnextloc("* I'm sorry^1, Mom./", "obj_ch5_LW20_slash_Step_0_gml_1694_0");
		c_msgnextloc("* I'll be right over./%", "obj_ch5_LW20_slash_Step_0_gml_1695_0");
		c_talk_wait();
		c_sprite(spr_noelle_tired_fallen_phone_bring_down);
		c_imageindex(0);
		c_wait(8);
		c_imageindex(1);
		c_wait(30);
		c_sprite(spr_noelle_tired_fallen_phone_put_away);
		c_animate(0, 3, 0.1);
		c_wait(4);
		c_sound_play(snd_noise);
		c_wait(90);
		c_speaker("noelle");
		c_fefc(0, 0);
		c_msgsetloc(0, "* Kris.../", "obj_ch5_LW20_slash_Step_0_gml_1719_0");
		c_msgnextloc("* Kris..^1. please.../", "obj_ch5_LW20_slash_Step_0_gml_1720_0");
		c_msgnextloc("* Just..^1. tell Susie I REALLY wanted to talk to her^1, but.../", "obj_ch5_LW20_slash_Step_0_gml_1721_0");
		c_msgnextloc("* I just..^1. I just had to.../%", "obj_ch5_LW20_slash_Step_0_gml_1722_0");
		c_talk_wait();
		c_sound_play(snd_noise);
		c_sprite(spr_noelle_walk_up_lw);
		c_halt();
		c_wait(15);
		c_sprite(spr_noelle_walk_left_head_down);
		c_autodepth(0);
		c_depth(968000);
		c_imagespeed(0.2);
		c_walkdirect_wait(-40, 99, 70);
		c_wait(60);
		c_customfunc(function() {
			if (scr_flag_get(1324) != 2)
				scr_flag_set(1324, 2);
		});
		c_wait(60);
		c_sel(su);
		c_autowalk(0);
		c_autodepth(0);
		c_depth(969000);
		c_sprite(spr_susie_walk_ice_cream_right);
		c_setxy(-80, 86);
		c_visible(1);
		c_imagespeed(0.2);
		c_walkdirect_wait(95, 86, 45);
		c_var_instance(id, "susie_ice", true);
		c_wait(30);
		c_msgside("top");
		c_speaker("susie");
		c_msgsetloc(0, "\\Eo* Hey^1, Noelle!^1! You here!^1? They had to make more mint!!/%", "obj_ch5_LW20_slash_Step_0_gml_1768_0");
		c_talk_wait();
		c_wait(60);
		c_speaker("susie");
		c_msgsetloc(0, "\\E6* ..^1. Noelle?/%", "obj_ch5_LW20_slash_Step_0_gml_1775_0");
		c_talk_wait();
		c_wait_if(su_actor, "sprite_index", "=", 1047);
		c_wait_if(su_actor, "x", ">=", 200);
		c_var_instance(id, "susie_ice", false);
		c_sel(su);
		c_halt();
		c_wait(30);
		c_sel(su);
		c_sprite(spr_susie_walk_ice_cream_left);
		c_imagespeed(0.2);
		c_walkdirect_speed_wait(186, 86, 2);
		c_halt();
		c_emote("!", 30);
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\ER* .../", "obj_ch5_LW20_slash_Step_0_gml_1797_0");
		c_msgnextloc("\\EH* Hey Kris^1, wake the hell up!/%", "obj_ch5_LW20_slash_Step_0_gml_1798_0");
		c_talk_wait();
		c_sound_play(snd_wing);
		c_sel(kr);
		c_autowalk(0);
		c_sprite(spr_kris_table_look_up);
		c_animate(0, 4, 0.2);
		c_wait(60);
		c_sound_play(snd_suslaugh);
		c_sel(su);
		c_sprite(spr_susie_icecream_laugh);
		c_imagespeed(0.2);
		c_sel(kr);
		c_sprite(spr_kris_table_look_right);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Hahahaha!^1! Dude^1, you look like a pineapple!/", "obj_ch5_LW20_slash_Step_0_gml_1819_0");
		c_msgnextloc("\\ES* Hey^1, uhhh^1, where's Noelle?/%", "obj_ch5_LW20_slash_Step_0_gml_1820_0");
		c_talk_wait();
		c_sel(kr);
		c_sound_play(snd_wing);
		c_autowalk(1);
		c_facing("l");
		c_setxy(63, 144);
		c_shakeobj();
		c_wait(15);
		c_walkdirect_wait(61, 95, 30);
		c_sel(su);
		c_sprite(spr_susie_walk_ice_cream_left);
		c_halt();
		c_sel(kr);
		c_walkdirect_wait(150, 95, 30);
		c_wait(15);
		c_speaker("susie");
		c_msgsetloc(0, "\\EZ* What^1? She had to..^1. go somewhere?/", "obj_ch5_LW20_slash_Step_0_gml_1845_0");
		c_msgnextloc("\\ER* .../", "obj_ch5_LW20_slash_Step_0_gml_1846_0");
		c_msgnextloc("\\E9* So what^1, dumbass^1? That just means we gotta follow her^1, right?/", "obj_ch5_LW20_slash_Step_0_gml_1847_0");
		c_msgnextloc("\\E2* No time to waste!/%", "obj_ch5_LW20_slash_Step_0_gml_1848_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed);
		c_wait_box(2);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_disappointed_look);
		c_wait_box(3);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_smile);
		c_wait_box(4);
		c_sel(su);
		c_sprite(sp_susie_ice_cream_grin);
		c_wait_talk();
		c_wait(5);
		c_sel(su);
		c_sprite(spr_susie_ice_cream_eat);
		c_imageindex(0);
		c_wait(8);
		c_snd_play(snd_noise);
		c_snd_play(snd_swallow);
		c_imageindex(1);
		c_shakeobj();
		c_wait(60);
		c_sound_play(snd_sussurprise);
		c_sprite(sp_susie_ice_cream_brain_freeze);
		c_wait(6);

		var _incindex = function() {
			__timer++;

			if (__timer == 6) {
				image_index++;
				__timer = 0;
			}
		};

		var _nothing = function() {
		};

		su_actor.__timer = 0;
		c_set_func(su_actor, undefined, _incindex);
		c_speaker("susie");
		c_msgsetloc(0, "\\Ek* Agh^1! Brain freeze!/%", "obj_ch5_LW20_slash_Step_0_gml_1892_0");
		c_talk_wait();
		c_set_func(su_actor, undefined, _nothing);
		c_var_instance(id, "susie_flip", true);
		c_wait_if(id, "susie_flip", "=", false);
		c_wait(15);
		c_sprite(spr_susie_walk_left_lw);
		c_halt();
		c_addxy(0, 3);
		c_speaker("susie");
		c_msgsetloc(0, "\\El* Alright^1, let's go^1, pineapple face./%", "obj_ch5_LW20_slash_Step_0_gml_1906_0");
		c_talk_wait();
		c_var_instance(id, "ocean_sound_stop", true);
	}

	c_mus2("volume", 0, 30);
	c_pannable(1);
	c_panobj(kr_actor, 30);
	c_wait(31);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 3 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	global.facing = 0;
	global.plot = 190;
	clean_up();
	con = -99;

	if (zorgon_exit_active)
		con = 10;
}

if (phone_throw) {
	phone_throw_timer++;

	if (phone_throw_timer == 1) {
		var phone_marker = scr_marker(su_actor.x + 30, su_actor.y - 8, spr_cellphone_diagonal);
		phone_marker.depth = su_actor.depth - 50;
		phone_marker.hspeed = 10;
		phone_marker.vspeed = -10;
		phone_marker.gravity = 0.8;
		scr_doom(phone_marker, 60);
	}

	if (phone_throw_timer == 30)
		snd_play_x(snd_noise, 0.8, 0.8);
}

if (susie_ice) {
	susie_ice_timer++;

	if (susie_ice_timer >= 1) {
		if (susie_ice_timer == 1)
			susie_ice_flip++;

		var target_x = ((susie_ice_flip % 2) == 0) ? 95 : 245;

		with (su_actor)
			sprite_index = (target_x == 95) ? spr_susie_walk_ice_cream_left : spr_susie_walk_ice_cream_right;

		with (su_actor)
			x = scr_movetowards(x, target_x, 3);

		if (susie_ice_timer >= 45)
			susie_ice_timer = 0;
	}
}

if (ocean_sound_start) {
	ocean_sound_start = false;
	oceansong[0] = snd_init("ocean.ogg");
	oceansong[1] = mus_loop(oceansong[0]);
	mus_volume(oceansong[1], 0, 0);
	mus_volume(oceansong[1], 0.5, 30);
}

if (ocean_sound_stop) {
	ocean_sound_stop = false;
	mus_volume(oceansong[1], 0, 30);
	scr_script_delayed(snd_free, 31, oceansong[1]);
}

if (susie_flip) {
	if (su_actor.image_xscale < 0) {
		with (su_actor)
			scr_flip("x");
	}

	susie_flip = false;
}

global.tempflag[63] = face_extended;

if (exit_attempt) {
	if (exit_con == 3 && !d_ex()) {
		exit_con = 4;
		obj_mainchara.x = kr_actor.x;
		obj_mainchara.y = kr_actor.y;

		with (kr_actor)
			visible = 0;

		with (obj_mainchara)
			visible = 1;

		global.interact = 0;
		global.facing = 0;
	}

	if (exit_con == 4 && global.interact == 0) {
		if (left_h() || right_h() || up_h() || down_h()) {
			kris_move_timer++;

			if (i_ex(obj_mainchara)) {
				obj_mainchara.bwspeed = clamp(obj_mainchara.bwspeed - (kris_move_timer * 0.02), 0, 1);

				if (obj_mainchara.run == 1)
					obj_mainchara.bwspeed -= 0.04;

				if (obj_mainchara.bwspeed <= 0) {
					exit_con = 5;
					scr_delay_var("exit_con", 6, 1);
					kr_actor.x = obj_mainchara.x;
					kr_actor.y = obj_mainchara.y;

					with (kr_actor)
						visible = 1;

					with (obj_mainchara)
						visible = 0;

					global.interact = 1;

					if (right_h())
						exit_fall_sprite = 2502;
				}
			}
		}
	}

	if (exit_con == 6) {
		exit_attempt = false;
		obj_mainchara.bwspeed = 3;
	}
}

if (zorgon_mode) {
	var triggered = false;
	var flag = "";

	with (obj_trigger) {
		if (place_meeting(x, y, obj_ch5_LW20_zorgon)) {
			triggered = true;
			flag = extflag;
		}
	}

	if (triggered && !zorgon_controller.is_paused()) {
		with (zorgon_controller)
			pause();

		if (flag == "zorgon_exit") {
			zorgon_controller.x = 31;
			scr_speaker("susie");
			msgsetloc(0, "\\E0* Nah^1, not yet^1. You don't have enough practice./", "obj_ch5_LW20_slash_Step_0_gml_1646_0");
			msgnextloc("\\E2* Let's go up and down the beach./%", "obj_ch5_LW20_slash_Step_0_gml_1647_0");
			var d = d_make();
		} else if (flag == "zorgon_beach") {
			zorgon_mode = false;

			with (obj_mainchara)
				cutscene = 1;

			with (obj_trigger)
				instance_destroy();

			exit;
		}
	}

	if (zorgon_controller.is_paused()) {
		if (!d_ex())
			zorgon_controller.resume();
	}
}

if (zorgon_exit_active) {
	var triggered = false;
	var flag = "";

	with (obj_trigger) {
		if (place_meeting(x, y, obj_mainchara)) {
			triggered = true;
			flag = extflag;
		}
	}

	if (triggered && global.interact == 0) {
		global.interact = 1;

		if (flag == "beach_exit") {
			con = 50;

			with (obj_trigger)
				instance_destroy();
		}
	}
}

if (con == 50 && !d_ex()) {
	con = 52;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(su);
	c_sprite(spr_susie_sheeh_lw_left);
	c_shakeobj();
	c_sel(kr);
	c_autowalk(0);
	c_customfunc(function() {
		kr_actor.sprite_index = spr_kris_fall_down_normal;
	});
	c_addxy(0, 4);
	c_snd_play(snd_wing);
	c_var_lerp("image_index", 0, 2, 8);
	c_var_lerp_to("y", kr_actor.y + 6, 6, 3, "out");
	c_var_lerp_to("x", kr_actor.x - 6, 6, 3, "out");
	c_wait(6);
	c_snd_play(snd_bump);
	c_shakeobj();
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_angry_down_lw);
	c_shakeobj();
	c_wait(5);
	c_speaker("susie");
	c_msgsetloc(0, "\\E5* You don't need it again^1, dumbass!/", "obj_ch5_LW20_slash_Step_0_gml_1660_0");
	c_msgnextloc("\\E9* Heheheh..^1. hahaha!/%", "obj_ch5_LW20_slash_Step_0_gml_1661_0");
	c_talk();
	c_wait_box(1);
	c_sel(su);
	c_sprite(spr_susie_walk_left_lw);
	c_wait_talk();
	c_sndplay(snd_suslaugh);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_laugh_lw_left);
	c_addxy(2, 0);
	c_imagespeed(0.2);
	c_wait(60);
	c_halt();
	c_sel(su);
	c_addxy(-2, 0);
	c_facing("l");
	c_autowalk(1);
	c_walkdirect_wait((kr_actor.x - 6) + 20, (kr_actor.y + 6) - 7, 12);
	c_facing("l");
	c_speaker("susie");
	c_msgsetloc(0, "\\ED* I was.../", "obj_ch5_LW20_slash_Step_0_gml_1667_0");
	c_msgnextloc("\\ES* I dunno why^1, but I was.../", "obj_ch5_LW20_slash_Step_0_gml_1668_0");
	c_msgnextloc("\\ET* Really worried about you guys./", "obj_ch5_LW20_slash_Step_0_gml_1669_0");
	c_msgnextloc("\\ER* You were both acting kinda weird and.../", "obj_ch5_LW20_slash_Step_0_gml_1670_0");
	c_msgnextloc("\\ES* I'm..^1. just glad you're okay./", "obj_ch5_LW20_slash_Step_0_gml_1671_0");
	c_msgnextloc("\\EK* ..^1. I probably said something weird again^1, heh./%", "obj_ch5_LW20_slash_Step_0_gml_1672_0");
	c_talk();
	c_wait_box(1);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_head_turn_left);
	c_wait_box(2);
	c_sel(su);
	c_sprite(spr_susie_head_down_left);
	c_wait_box(4);
	c_sel(su);
	c_sprite(spr_susie_walk_back_arm_lw_left);
	c_wait_box(5);
	c_sel(su);
	c_sprite(spr_susie_head_down_blush);
	c_wait_talk();
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_kris_help_up);
	c_var_lerp("image_index", 0, 9, 40);
	c_wait_if(su_actor, "image_index", ">=", 3);
	c_snd_play(snd_wing);
	c_sel(kr);
	c_visible(0);
	c_wait_if(su_actor, "image_index", ">=", 9);
	c_wait(5);
	c_sel(su);
	c_facing("l");
	c_sel(kr);
	c_facing("r");
	c_visible(1);
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Let's go^1, 'k?/%", "obj_ch5_LW20_slash_Step_0_gml_1678_0");
	c_talk_wait();
	c_sel(kr);
	c_autowalk(1);
	c_walkdirect(-60, kr_actor.y, 80);
	c_wait(15);
	c_sel(su);
	c_autowalk(1);
	c_walkdirect(-40, su_actor.y, 80);
	c_wait(20);
	c_customfunc(function() {
		with (instance_create(0, 0, obj_fadeout))
			fadespeed = 1/15;
	});
	c_wait(30);
	c_customfunc(function() {
		room_goto(room_town_north);
	});
	c_wait(900000000);
	c_pannable(1);
	c_panobj(kr_actor, 30);
	c_wait(31);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}
