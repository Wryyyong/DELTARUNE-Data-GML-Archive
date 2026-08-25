if (con < 0)
	exit;

if (i_ex(obj_shop_vending))
	exit;

if (con == 0 && !d_ex()) {
	con = 1;
	snd_play(snd_item);
	scr_speaker("no_name");
	msgsetloc(0, "* (Free drinks were dispensed in a non-item way.)/", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_15_0");
	scr_anyface_next("susie", "9");
	msgnextloc("\\E9* Awesome^1, now we all got our FREE drinks./", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_17_0");
	msgnextloc("\\E7* And FREE straws^1? Let's go./%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_18_0");
	d_make();
}

if (con == 1 && !d_ex()) {
	con = 2;
	alarm[0] = 30;
	snd_play(snd_straw_drink_long_annoying_short);
}

if (con == 3 && !d_ex()) {
	con = (scr_flag_get(1850) == 2) ? 10 : 20;
	scr_speaker("susie");
	msgsetloc(0, "\\EK* Damn^1, I'm already out./", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_37_0");
	msgnextloc("\\E7* ..^1. can I have a sip of you guys's?/%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_38_0");
	var d = d_make();
	d.stay = 3;
}

if (con == 10 && !d_ex()) {
	con = 11;
	scr_speaker("ralsei");
	msgsetloc(0, "\\E2* Of course^1, Susie!/", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_49_0");
	msgnextloc("\\E1* (After all^1, it's thanks to her I got my favorite...)/%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_50_0");
	d_make();
}

if (con == 11 && !d_ex()) {
	con = 12;
	alarm[0] = 100;
	snd_play(snd_straw_drink_long);
}

if (con == 13 && !d_ex()) {
	con = 50;
	scr_flag_set(1879, 4);
	scr_speaker("susie");
	msgsetloc(0, "\\Ep* Sorry^1, BIIIIG sip^1! Hahaha!!/", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_68_0");
	scr_anyface_next("ralsei", "p");
	msgnextloc("\\Ep* (That..^1. was mine...)/%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_70_0");
	d_make();
}

if (con == 20 && !d_ex()) {
	con = 21;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Stop her!!!", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_84_0"), stringsetloc("#Yea", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_85_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "\\C2", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_91_0");
	d_make();
}

if (con == 21) {
	if (global.choice < 0) {
		choosetimer++;

		if (choosetimer == 30) {
			if (obj_choicer_neo.choiced == 0) {
				con = 40;

				with (obj_choicer_neo) {
					canchoose = 0;
					choiced = 1;
					instance_destroy();
				}

				if (i_ex(obj_writer)) {
					with (obj_writer)
						instance_destroy();
				}
			}
		}

		if (choosetimer == 35 && i_ex(obj_dialoguer)) {
			with (obj_dialoguer)
				instance_destroy();
		}
	} else {
		con = 22;
		k_d();
	}
}

if (con == 22 && !d_ex()) {
	con = 24;

	if (global.choice == 0) {
		con = 25;
		alarm[0] = 30;
		scr_flag_set(1879, 2);
		snd_play(snd_item);
	} else if (global.choice == 1) {
		con = 27;
		scr_flag_set(1879, 3);
		scr_speaker("susie");
		msgsetloc(0, "\\EK* Nah^1, you're being weird about it./%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_152_0");
		d_make();
	}
}

if (con == 26 && !d_ex()) {
	con = 50;
	scr_speaker("susie");
	msgsetloc(0, "\\EE* .../", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_162_0");
	scr_anyface_next("ralsei", "D");
	msgnextloc("\\ED* .../", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_164_0");
	scr_anyface_next("susie", "M");
	msgnextloc("\\EM* Fine^1, you have it./", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_166_0");
	scr_anyface_next("ralsei", "Q");
	msgnextloc("\\EQ* (Umm^1, that was an interesting idea^1, Kris...!)/", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_168_0");
	msgnextloc("\\ED* (Biting^1, the opposite end of the straw...)/%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_169_0");
	d_make();
}

if (con == 27 && !d_ex()) {
	con = 28;
	alarm[0] = 100;
	snd_play(snd_straw_drink_long);
}

if (con == 29 && !d_ex()) {
	con = 50;
	scr_speaker("ralsei");
	msgsetloc(0, "\\EU* (That..^1. was mine...)/%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_187_0");
	d_make();
}

if (con == 40 && !d_ex()) {
	con = 41;
	alarm[0] = 100;
	snd_play(snd_straw_drink_long);
}

if (con == 42 && !d_ex()) {
	con = 43;
	scr_flag_set(1879, 1);
	scr_speaker("susie");
	msgsetloc(0, "\\Ep* Oops^1. My sip too big./", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_208_0");
	scr_anyface_next("ralsei", "1");
	msgnextloc("\\E1* Kris^1, um^1, would you like some of mine...?/", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_210_0");
	msgnextloc("\\EQ* Or^1, um^1, rather than asking^1, I can just give you some!/%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_211_0");
	d_make();
}

if (con == 43 && !d_ex()) {
	con = 44;
	alarm[0] = 60;
	snd_play(snd_reverse_splat);
}

if (con == 45 && !d_ex()) {
	con = 50;
	scr_speaker("susie");
	msgsetloc(0, "\\EK* ..^1. weirdos./%", "obj_dw_fcastle_cafe_drink_slash_Step_0_gml_228_0");
	d_make();
}

if (con == 50 && !d_ex()) {
	con = -1;
	global.interact = 0;
	instance_destroy();
}
