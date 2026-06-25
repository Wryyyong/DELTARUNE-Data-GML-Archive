if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = -1;
	scr_delay_var("con", 12, 30);
	global.interact = 1;
	snd_play(snd_knock);
}

if (con == 12 && !d_ex()) {
	con = 100;
	scr_speaker("no_name");
	msgsetloc(0, "* (No response.)/%", "obj_town_mid_doors_slash_Step_0_gml_21_0");
	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 22;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Knock#together", "obj_town_mid_doors_slash_Step_0_gml_37_0"), stringsetloc("#Don't", "obj_town_mid_doors_slash_Step_0_gml_38_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* (Knockable door.)/", "obj_town_mid_doors_slash_Step_0_gml_44_0");
	msgnext("\\C2");
	var d = d_make();
	d.stay = 5;
}

if (con == 22 && global.choice != -1) {
	con = -1;
	k_d();

	if (global.choice == 0) {
		con = 23;
		scr_delay_var("con", 24, 1);
		scr_flag_set(1748, 1);
	} else {
		con = 100;
	}
}

if (con == 24 && !d_ex()) {
	con = 100;
	global.writersnd[0] = snd_knock;
	scr_speaker("susie");
	msgsetloc(0, "\\EL* Alright^1, team knock^1. You ready?/", "obj_town_mid_doors_slash_Step_0_gml_74_0");
	scr_anyface_next("noelle", "2");
	msgnextloc("\\E2* ??^1? Sure...?/", "obj_town_mid_doors_slash_Step_0_gml_76_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("\\S0* (Knock knock knock...)/", "obj_town_mid_doors_slash_Step_0_gml_78_0");
	msgnextloc("* What the!^1? That knock was so powerful.../", "obj_town_mid_doors_slash_Step_0_gml_79_0");
	msgnextloc("* I realize now that the strongest knock^1, can't be made alone./", "obj_town_mid_doors_slash_Step_0_gml_80_0");
	msgnextloc("* It must come from..^1. the bonds of eternal companionship./", "obj_town_mid_doors_slash_Step_0_gml_81_0");
	scr_anyface_next("susie", "L");
	msgnextloc("\\EL* Nice./%", "obj_town_mid_doors_slash_Step_0_gml_83_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var small_text = stringsetloc("(Though, this didn't have\nanything to do with that?)", "obj_town_mid_doors_slash_Step_0_gml_94_0");
	var sf = {
		x: 282,
		y: 214
	};
	scr_smallface(0, "noelle", 2, sf.x, sf.y, small_text);
	scr_speaker("susie");
	msgsetloc(0, "\\E2* Damn^1, Festival's kinda awesome./", "obj_town_mid_doors_slash_Step_0_gml_98_0");
	scr_anyface_next("noelle", "4");
	msgnextloc("\\E4* Gosh^1, yeah!\\f0/%", "obj_town_mid_doors_slash_Step_0_gml_100_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = -1;
	scr_delay_var("con", 42, 30);
	global.interact = 1;
	snd_play(snd_knock);
}

if (con == 42 && !d_ex()) {
	con = 100;
	scr_speaker("susie");
	msgsetloc(0, "\\EC* Damn^1, no one's home./%", "obj_town_mid_doors_slash_Step_0_gml_121_0");
	d_make();
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = -1;
	scr_delay_var("con", 52, 30);
	global.interact = 1;
	snd_play(snd_knock);
}

if (con == 52 && !d_ex()) {
	con = 100;
	scr_speaker("susie");
	msgsetloc(0, "\\EC* Even this one's empty./%", "obj_town_mid_doors_slash_Step_0_gml_142_0");
	d_make();
}

if (con == 60 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E7* Hey^1, sweet^1, no one's in there./", "obj_town_mid_doors_slash_Step_0_gml_154_0");
	msgnextloc("\\EK* That means free grape soda..^1. and^1, uh.../", "obj_town_mid_doors_slash_Step_0_gml_155_0");
	msgnextloc("\\E7* We could wear their uniforms and pretend to work there?/", "obj_town_mid_doors_slash_Step_0_gml_156_0");
	msgnextloc("\\EA* And take like^1, pics of us standing on the salad.../", "obj_town_mid_doors_slash_Step_0_gml_157_0");
	msgnextloc("\\EK* ..^1. damn^1, it's locked./%", "obj_town_mid_doors_slash_Step_0_gml_158_0");
	d_make();
}

if (con == 65 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E7* Dude^1, there's a pepperoni on the floor right in there./", "obj_town_mid_doors_slash_Step_0_gml_168_0");
	msgnextloc("\\E8* Think I can grab it with my tongue under the door?/", "obj_town_mid_doors_slash_Step_0_gml_169_0");
	msgnextloc("\\EC* ..^1. damn^1, it's too far./%", "obj_town_mid_doors_slash_Step_0_gml_170_0");
	d_make();
}

if (con == 70 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E0* ..^1. this house^1, it's pretty new^1, right?/%", "obj_town_mid_doors_slash_Step_0_gml_182_0");
	d_make();
}

if (con == 75 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E1* Don't really remember what was here before^1, though./%", "obj_town_mid_doors_slash_Step_0_gml_192_0");
	d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
