with (npc_yellow) {
	var QuestionThis = stringsetloc("#Question This", "obj_dw_garden_diner_slash_Other_11_gml_6_0");
	var LeaveHim = stringsetloc("#Leave Him", "obj_dw_garden_diner_slash_Other_11_gml_7_0");

	hatjump = function() {
		hat = scr_marker_ext(marker.x + 12, marker.y, spr_yellow_hat, 2, 2);

		with (hat) {
			snd_play(snd_wing, 0.7, 1.2);
			scr_limitval_upper(undefined, "y", y);
			gravity = 0.7;
			vspeed = -6;
		}
	};

	hatkill = function() {
		with (obj_marker) {
			if (sprite_index == spr_yellow_hat)
				instance_destroy();
		}
	};

	if (myinteract == 0) {
		marker.sprite_index = spr_yellow_sit_left;
		marker.image_index = 0;
	}

	if (myinteract == 3) {
		marker.sprite_index = spr_yellow_sit_down;
		global.interact = 1;

		if (talked == 0) {
			scr_speaker("yellow");
			msgsetloc(0, "* Yippee kay-yay^1, nothin' like a night at the Ol' Saloon./", "obj_dw_garden_diner_slash_Other_11_gml_34_0");
			msgnextloc("* I'm gonna eat so many cowboy-appropriate meals./", "obj_dw_garden_diner_slash_Other_11_gml_35_0");
			var option1 = stringsetloc("#Learn More", "obj_dw_garden_diner_slash_Other_11_gml_36_0");
			var option2 = stringsetloc("#Leave Him", "obj_dw_garden_diner_slash_Other_11_gml_37_0");
			scr_readychoicer(option1, option2);
			myinteract = 4;
			d_make();
			talked = 1;

			with (obj_dw_garden_diner) {
				yellowtalk = 1;
				updateflags();
			}
		} else {
			scr_speaker("yellow");
			msgsetloc(0, "* The problem with menus^1, they have too many prices and values./", "obj_dw_garden_diner_slash_Other_11_gml_51_0");
			msgnextloc("* They oughtta make a menu with only one choice^1. 'd be easier./%", "obj_dw_garden_diner_slash_Other_11_gml_52_0");
			myinteract = 9;
			d_make();
		}

		talked++;
	}

	if (myinteract == 4 && global.choice != -1) {
		if (global.choice == 0) {
			k_d(1);
			scr_speaker("susie");
			msgsetloc(0, "\\EK* Like what?/", "obj_dw_garden_diner_slash_Other_11_gml_67_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* M..^1. m..../", "obj_dw_garden_diner_slash_Other_11_gml_69_0");
			msgnextloc("* Medals...?/", "obj_dw_garden_diner_slash_Other_11_gml_70_0");
			scr_anyface_next("ralsei", "1");
			msgnextloc("\\E1* Won't you get sick if you eat that?/", "obj_dw_garden_diner_slash_Other_11_gml_72_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* H..^1. huh??/", "obj_dw_garden_diner_slash_Other_11_gml_74_0");
			msgnextloc("* Oh no..^1. I don't wanna get sick.../", "obj_dw_garden_diner_slash_Other_11_gml_75_0");
			msgnextloc("* I can't believe I have to get sick.../", "obj_dw_garden_diner_slash_Other_11_gml_76_0");
			msgnextloc("* ..^1. maybe Blue can take my medals for me.../", "obj_dw_garden_diner_slash_Other_11_gml_77_0");
			var option1 = stringsetloc("#Reassure Him", "obj_dw_garden_diner_slash_Other_11_gml_78_0");
			var option2 = stringsetloc("#Leave Him Be", "obj_dw_garden_diner_slash_Other_11_gml_79_0");
			scr_readychoicer(option1, option2);
			d_make();
			scr_msgno_func(7, function() {
				marker.sprite_index = spr_yellow_sit_down_surprised;
				hatjump();
			});
			scr_msgno_func(8, function() {
				marker.sprite_index = spr_yellow_sit_left_shakehead;
				marker.image_speed = 0.16666666666666666;
				hatkill();
			});
			myinteract++;
		} else {
			endConvo();
		}
	}

	if (myinteract == 5 && global.choice != -1) {
		if (global.choice == 0) {
			k_d(1);
			marker.image_speed = 0;
			scr_speaker("ralsei");
			msgsetloc(0, "\\E6* You don't have to order^1, um^1, medals^1, if you don't want to./", "obj_dw_garden_diner_slash_Other_11_gml_109_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* Oh^1, phew. I was jus' thinking I'd have some Orange Juice./", "obj_dw_garden_diner_slash_Other_11_gml_111_0");
			msgnextloc("* She puts a lot of effort into makin' it./", "obj_dw_garden_diner_slash_Other_11_gml_112_0");
			scr_anyface_next("ralsei", "8");
			msgnextloc("\\E8* Oh^1, the cook?/", "obj_dw_garden_diner_slash_Other_11_gml_114_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* No^1, Orange!/", "obj_dw_garden_diner_slash_Other_11_gml_116_0");
			scr_anyface_next("susie", "C");
			msgnextloc("\\EC* Huh?/", "obj_dw_garden_diner_slash_Other_11_gml_118_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* It's called \"Orange Juice\" 'cause it comes from some'un named Orange./", "obj_dw_garden_diner_slash_Other_11_gml_120_0");
			var option1 = QuestionThis;
			var option2 = LeaveHim;
			scr_readychoicer(option1, option2);
			d_make();
			scr_msgno_func(2, function() {
				marker.sprite_index = spr_yellow_sit_down;
			});
			myinteract++;
		} else {
			endConvo();
		}
	}

	if (myinteract == 6 && global.choice != -1) {
		if (global.choice == 0) {
			k_d(1);
			scr_speaker("susie");
			msgsetloc(0, "\\EK* Uh^1, no^1. It comes from a fruit./", "obj_dw_garden_diner_slash_Other_11_gml_146_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* Oh no..^1. I been drinking FRUIT's juice!?/", "obj_dw_garden_diner_slash_Other_11_gml_148_0");
			msgnextloc("* Thought I was drinking human's juice..^1. like natural.../", "obj_dw_garden_diner_slash_Other_11_gml_149_0");
			scr_anyface_next("ralsei", "9");
			msgnextloc("\\E9* Human beings don't^1, um..^1. generate..^1. juice./", "obj_dw_garden_diner_slash_Other_11_gml_151_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* Huh^1? But she LOOKS like a human bean^1! Cowboy's honor!!/", "obj_dw_garden_diner_slash_Other_11_gml_153_0");
			msgnextloc("* She even has a tail!/", "obj_dw_garden_diner_slash_Other_11_gml_154_0");
			var option1 = QuestionThis;
			var option2 = LeaveHim;
			scr_readychoicer(option1, option2);
			d_make();
			scr_msgno_func(2, function() {
				marker.sprite_index = spr_yellow_sit_down_surprised;
				hatjump();
			});
			scr_msgno_func(3, function() {
				marker.sprite_index = spr_yellow_sit_left_shakehead;
				marker.image_speed = 0.16666666666666666;
				hatkill();
			});
			scr_msgno_func(5, function() {
				marker.sprite_index = spr_yellow_sit_left_shakehead;
				marker.image_speed = 0;
			});
			scr_msgno_func(7, function() {
				marker.sprite_index = spr_yellow_sit_down;
				marker.image_speed = 0;
			});
			myinteract++;
		} else {
			endConvo();
		}
	}

	if (myinteract == 7 && global.choice != -1) {
		if (global.choice == 0) {
			k_d(1);
			scr_speaker("susie");
			msgsetloc(0, "\\EB* ..^1. do YOU have a tail?/", "obj_dw_garden_diner_slash_Other_11_gml_197_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* Haha^1, of course I.../", "obj_dw_garden_diner_slash_Other_11_gml_199_0");
			msgnextloc("* ..^1. hm./", "obj_dw_garden_diner_slash_Other_11_gml_200_0");
			msgnextloc("* Well I'll be^1. Looks like I left it at home./", "obj_dw_garden_diner_slash_Other_11_gml_201_0");
			scr_anyface_next("susie", "6");
			msgnextloc("\\E6* What kind of tail even is it?/", "obj_dw_garden_diner_slash_Other_11_gml_203_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* Well^1, I am a cowboy so I'dn assume it'd be a cow's tail./", "obj_dw_garden_diner_slash_Other_11_gml_205_0");
			scr_anyface_next("ralsei", "9");
			msgnextloc("\\E9* .../", "obj_dw_garden_diner_slash_Other_11_gml_207_0");
			scr_anyface_next("susie", "7");
			msgnextloc("\\E7* OK well see ya./", "obj_dw_garden_diner_slash_Other_11_gml_209_0");
			scr_anyface_next("yellow", 0);
			msgnextloc("* Have a nice ride on the prairie^1, y'all!/", "obj_dw_garden_diner_slash_Other_11_gml_211_0");
			msgnextloc("* And..^1. stay outta justice's way./", "obj_dw_garden_diner_slash_Other_11_gml_212_0");
			scr_anyface_next("ralsei", "8");
			msgnextloc("\\E8* Why thank you^1, sir./%", "obj_dw_garden_diner_slash_Other_11_gml_214_0");
			d_make();
			scr_msgno_func(4, function() {
				marker.sprite_index = spr_yellow_sit_down_surprised;
				hatjump();
			});
			scr_msgno_func(8, function() {
				marker.sprite_index = spr_yellow_sit_down;
				hatkill();
			});
			scr_msgno_func(15, function() {
				marker.sprite_index = spr_yellow_sit_down_downeyes;
				hatkill();
			});
			myinteract = 9;
		} else {
			endConvo();
		}
	}

	if (myinteract == 9 && !d_ex())
		endConvo();
}
