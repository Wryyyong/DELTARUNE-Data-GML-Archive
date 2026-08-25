if (con < 0)
	exit;

if (con == 0 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_customfunc(function() {
		npc_animate = true;
		npc_animate_target = _elnina_npc;
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* This is the Love Dojo^1. It's only for couples.../", "obj_room_castle_dojo_slash_Step_0_gml_22_0");
	c_msgnextloc("* And literally only couples^1, as in DIVISIBLE BY TWO PEOPLE^1, ONLY^1, to be in love./", "obj_room_castle_dojo_slash_Step_0_gml_24_0");
	c_msgnextloc("* Get it^1? Forecast says..^1. three is a forbidden number./", "obj_room_castle_dojo_slash_Step_0_gml_26_0");
	c_msgnextloc("* That being said^1, could we..^1. get your opinion on something?/", "obj_room_castle_dojo_slash_Step_0_gml_28_0");
	c_msgnextloc("* Like..^1. does Clover count as one person^1, or three?/", "obj_room_castle_dojo_slash_Step_0_gml_30_0");
	c_msgnextloc("* I'm not sure if I should support this relationship^1, or be VERY intolerant./%", "obj_room_castle_dojo_slash_Step_0_gml_32_0");
	c_talk();
	c_wait_box(1);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_box(2);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(3);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_box(4);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(5);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_talk();
	c_waitcustom();
}

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_customfunc(function() {
		npc_animate = true;
		npc_animate_target = _lanino_npc;
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* Well..^1. three is bad^1, but^1, you know^1, we never did try..^1. four./", "obj_room_castle_dojo_slash_Step_0_gml_83_0");
	c_msgnextloc("* Four!^1? Haha^1, of course^1! It's even divisible by two^1! More stable!/", "obj_room_castle_dojo_slash_Step_0_gml_84_0");
	c_msgnextloc("* .../", "obj_room_castle_dojo_slash_Step_0_gml_85_0");
	c_msgnextloc("* ..^1. just kidding^1, right^1? Ha ha./", "obj_room_castle_dojo_slash_Step_0_gml_86_0");
	c_msgnextloc("* Yeah^1, ha ha^1. Just kidding^1! Ha ha./%", "obj_room_castle_dojo_slash_Step_0_gml_87_0");
	c_talk();
	c_wait_box(1);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(2);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_box(3);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(4);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_talk();
	c_waitcustom();
}

if (con == 20 && !d_ex()) {
	con = 25;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#This is#your own doing", "obj_room_castle_dojo_slash_Step_0_gml_131_0"), stringsetloc("#Listen#to him", "obj_room_castle_dojo_slash_Step_0_gml_132_0"), stringset(""), stringset("")];
	c_customfunc(function() {
		scr_miniface_init_sweet();
	});
	c_speaker("no_name");
	c_msgsetloc(0, "\\m3\t\t*Y..^1. yo^1, boss^1! No^1, handling&\tthree madamoizels..^1. it's&\tchill^1! Haha!/", "obj_room_castle_dojo_slash_Step_0_gml_142_0");
	c_msgnextloc("\\m3\t\t*Just gotta make..^1. three times&\tthe romantic DJ sets.../", "obj_room_castle_dojo_slash_Step_0_gml_143_0");
	c_msgnextloc("\\m3\t\t*..^1. boss^1, can I be real&\twith you for a sec?/", "obj_room_castle_dojo_slash_Step_0_gml_144_0");
	c_msgnext("\\C2");
	c_customfunc(function() {
		var d = d_make();
		d.side = 0;
	});
	c_waitcustom();
}

if (con == 25 && global.choice != -1 && customcon == 1) {
	con = 90;
	customcon = 0;
	k_d(3);
	c_waitcustom_end();
	c_msgside("top");

	if (global.choice == 0) {
		c_speaker("no_name");
		c_msgsetloc(0, "\\m3\t\t*H-huh!^1? Hey^1, boss^1, w-wait^1!&\tWait^1, listen^1! Wait!/", "obj_room_castle_dojo_slash_Step_0_gml_169_0");
		c_msgnextloc("\\m3\t\t*Why'd you say \"doing\" like it&\trhymes with \"boing\"!^1? What!?/%", "obj_room_castle_dojo_slash_Step_0_gml_170_0");
		c_talk_wait();
	} else if (global.choice == 1) {
		c_speaker("no_name");
		c_msgsetloc(0, "\\m3\t\t*These ladies^1, man^1, they're&\tkilling me./", "obj_room_castle_dojo_slash_Step_0_gml_175_0");
		c_msgnextloc("\\m3\t\t*I'm making them music^1, and&\tif I don't perfectly&\tinterweave their leitmotifs^1/", "obj_room_castle_dojo_slash_Step_0_gml_176_0");
		c_msgnextloc("\\m3\t\t*They go complete boom mic on&\tme^1, chief^1. Or like^1, a third of&\tthem does./", "obj_room_castle_dojo_slash_Step_0_gml_177_0");
		c_msgnextloc("\\m3\t\t*And they always want their&\t`#$@! in 3 4^1, with triplets./", "obj_room_castle_dojo_slash_Step_0_gml_178_0");
		c_msgnextloc("\\m3\t\t*And I'm like^1, ladies^1, I love&\tyou^1, my sweet beats^1, but 4 4&\tis good also./", "obj_room_castle_dojo_slash_Step_0_gml_179_0");
		c_msgnextloc("\\m3\t\t*But no^1, they want to hear the&\tthrees^1. So all my music is&\tturning into like^1,/", "obj_room_castle_dojo_slash_Step_0_gml_180_0");
		c_msgnextloc("\\m3\t\t*Pirate movie music dance&\tremixes^1, and just..^1. life is&\ttough^1, boss./", "obj_room_castle_dojo_slash_Step_0_gml_181_0");
		c_msgnextloc("\\m3\t\t*Man^1, when it was just me and&\tthe crew^1, we would just like/", "obj_room_castle_dojo_slash_Step_0_gml_182_0");
		c_msgnextloc("\\m3\t\t*We could interweave each&\tothers' leitmotifs all day./", "obj_room_castle_dojo_slash_Step_0_gml_183_0");
		c_msgnextloc("\\m3\t\t*Swing 'em^1. Remix 'em./", "obj_room_castle_dojo_slash_Step_0_gml_184_0");
		c_msgnextloc("\\m3\t\t*Where my boys at now^1. I don't&\tknow^1. It's been 24 hours^1. I&\tmight as well be dead./%", "obj_room_castle_dojo_slash_Step_0_gml_185_0");
		c_talk_wait();
		c_customfunc(function() {
			scr_flag_set(1720, 1);
		});
	}

	c_waitcustom();
}

if (con == 30 && !d_ex()) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_customfunc(function() {
		scr_miniface_init_sweet();
	});
	c_msgside("top");
	c_speaker("no_name");
	c_msgsetloc(0, "\\m3\t\t*I love madamoizels^1, boss^1. I&\tcall 'em that because they&\tare like a morsel^1, to me./", "obj_room_castle_dojo_slash_Step_0_gml_216_0");
	c_msgnextloc("\\m3\t\t*But my boys^1, they sustain me./", "obj_room_castle_dojo_slash_Step_0_gml_217_0");
	c_msgnextloc("\\m3\t\t*I'd do anything to see 'em.&\tEven go to Church^1, boss.&\tEven go monk mode^1, boss./%", "obj_room_castle_dojo_slash_Step_0_gml_218_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_customfunc(function() {
		npc_animate = true;
		npc_animate_target = _lanino_npc;
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* Ha^1! Welcome to LOVE DOJO./", "obj_room_castle_dojo_slash_Step_0_gml_241_0");
	c_msgnextloc("* It's ONLY for the hottest^1, stablest throuples in town./", "obj_room_castle_dojo_slash_Step_0_gml_242_0");
	c_msgnextloc("* ..^1. one of Clover's heads isn't into Cap'n^1, so we ignore her./", "obj_room_castle_dojo_slash_Step_0_gml_243_0");
	c_msgnextloc("* Right^1. Ignore her^1. I've been doing that./%", "obj_room_castle_dojo_slash_Step_0_gml_244_0");
	c_talk();
	c_wait_box(1);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(2);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_box(3);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_talk();
	c_waitcustom();
}

if (con == 45 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_customfunc(function() {
		npc_animate = true;
		npc_animate_target = _lanino_npc;
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* Please..^1. after your adventure..^1. bring Starwalker back safe./", "obj_room_castle_dojo_slash_Step_0_gml_285_0");
	c_msgnextloc("* Right^1. It would be horrible if it was just the two of us./", "obj_room_castle_dojo_slash_Step_0_gml_286_0");
	c_msgnextloc("* Yes^1, um..^1. just^1, horrible?/", "obj_room_castle_dojo_slash_Step_0_gml_287_0");
	c_msgnextloc("* We..^1. REALLY don't want another third./", "obj_room_castle_dojo_slash_Step_0_gml_288_0");
	c_msgnextloc("* Oh no^1, no^1, NO^1, we don't!/%", "obj_room_castle_dojo_slash_Step_0_gml_289_0");
	c_talk();
	c_wait_box(1);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(2);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_box(3);
	c_customfunc(function() {
		npc_animate_target = _elnina_npc;
		_lanino_npc.image_speed = 0;
		_lanino_npc.image_index = 0;
	});
	c_wait_box(4);
	c_customfunc(function() {
		npc_animate_target = _lanino_npc;
		_elnina_npc.image_speed = 0;
		_elnina_npc.image_index = 0;
	});
	c_wait_talk();
	c_waitcustom();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	c_waitcustom_end();
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex()) {
	con = -1;
	npc_animate = false;

	with (npc_animate_target) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate_target = -4;
	_elnina_npc.image_speed = 0;
	_elnina_npc.image_index = 0;
	_lanino_npc.image_speed = 0;
	_lanino_npc.image_index = 0;
	global.interact = 0;
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (obj_writer.halt >= 1) {
			with (npc_animate_target) {
				image_speed = 0;
				image_index = 0;
			}

			npc_animate_target = -4;
		} else {
			with (npc_animate_target)
				image_speed = 0.2;
		}
	}
}
