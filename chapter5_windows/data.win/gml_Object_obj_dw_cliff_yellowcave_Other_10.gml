npc_tail = scr_marker_fromasset(findsprite(spr_tree_fox_pink_tail, undefined, c_white));
npc_tail.image_speed = 0;

with (npc_tail) {
	scr_depth();
	visible = 0;
}

npc_speechthing_left = scr_makenpc_fromasset(findsprite(spr_dw_manor_cell_phone, undefined, c_red));
npc_speechthing_left.marker.image_blend = c_white;
npc_speechthing_right = scr_makenpc_fromasset(findsprite(spr_dw_manor_cell_phone, undefined, c_lime));
npc_speechthing_right.marker.image_blend = c_white;
npc_speechthing_right.dialogue_side = 0;
scr_setnpclogic(npc_speechthing_right, {
	animspeed: 0.5
}, function(arg0) {
	if (global.plot >= 400) {
		if (arg0) {
			scr_speaker("susie");
			msgsetloc(0, "\\E2* Heh^1, think Noelle would freak out if she met Lancer?/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_20_0");
			scr_anyface_next("no_name", 0);
			msgnextloc("\\M1* Yea..^1. probably./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_22_0");
			scr_anyface_next("susie", "K");
			msgnextloc("\\EK\\M0* Was talking to Ralsei^1, man./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_24_0");
			scr_anyface_next("no_name", 0);
			msgnextloc("\\M1* Yea..^1. me too./%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_26_0");
		} else {
			scr_speaker("susie");
			msgsetloc(0, "\\E0* Kinda reminds of Queen's jail./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_29_0");
			msgnextloc("\\EN* ..^1. heh..^1. wish Lancer could be here./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_30_0");
			scr_anyface_next("no_name", 0);
			msgnextloc("\\M1* Yea..^1. me too./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_32_0");
			scr_anyface_next("susie", "K");
			msgnextloc("\\EK\\M0* Wasn't talking to you^1, man./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_34_0");
			scr_anyface_next("no_name", 0);
			msgnextloc("\\M1* Yea..^1. me either./%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_36_0");
		}
	} else if (arg0) {
		scr_speaker("yellow");
		msgsetloc(0, "\\M4* Shh^1! I'm trying to listen for the bluegrass's music^1, if ya don't mind./%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_41_0");
	} else {
		scr_speaker("yellow");
		global.choicemsg[0] = stringsetloc("#Why?", "obj_dw_cliff_yellowcave_slash_Other_10_gml_44_0");
		global.choicemsg[1] = stringsetloc("#Nope", "obj_dw_cliff_yellowcave_slash_Other_10_gml_45_0");
		msgsetloc(0, "\\M1* Y'all seen any blue grasses around here?/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_46_0");
		msgnext("\\C2 ");
		return 1;
	}
}, function() {
	if (global.choice == 0) {
		global.choicemsg[0] = stringsetloc("#Why#Present?", "obj_dw_cliff_yellowcave_slash_Other_10_gml_53_0");
		global.choicemsg[1] = stringsetloc("#OK", "obj_dw_cliff_yellowcave_slash_Other_10_gml_54_0");
		scr_speaker("yellow");
		msgsetloc(0, "\\M1* Y'see^1, Blue really wanted some bluegrass./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_56_0");
		msgnextloc("* So^1, I'dna thunk I'd find some^1, so he can dance real good with it./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_57_0");
		msgnextloc("* Maybe even put it in a blue-quet^1, as an extra specialer present./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_58_0");
		msgnext("\\C2 ");
		return 2;
	} else {
		scr_speaker("yellow");
		msgsetloc(0, "\\M3* Hmm..^1. well^1, maybe some yeller grass would surfice./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_63_0");
		msgnextloc("* After all^1, that is the color I been best at^1, historifically./%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_64_0");
		return 0;
	}
}, function() {
	if (global.choice == 0) {
		global.choicemsg[0] = stringsetloc("#Why#Present?", "obj_dw_cliff_yellowcave_slash_Other_10_gml_69_0");
		global.choicemsg[1] = stringsetloc("#OK", "obj_dw_cliff_yellowcave_slash_Other_10_gml_70_0");
		scr_speaker("yellow");
		msgsetloc(0, "\\M1* I ain't been a cowboys for long^1, but.../", "obj_dw_cliff_yellowcave_slash_Other_10_gml_72_0");
		msgnextloc("\\M3* Blue's smile's^1, gotta be worth at least a hunder'd million medals./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_73_0");
		msgnextloc("* For a piece-a grass^1, gettin' to see that^1, it's almost a steal^1! Haha!/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_74_0");
		msgnextloc("\\M2* ..^1. w-wait^1. Does that mean^1, I'm stealin' smiles^1, from Blue?/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_75_0");
		msgnextloc("\\M3* Oh no..^1. I couldn't face him knowing I did that.../", "obj_dw_cliff_yellowcave_slash_Other_10_gml_76_0");
		msgnextloc("\\M2* Wait^1! I know^1! I'll just get him a hunder'd million grasses^1. Then it's all even./%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_77_0");
	} else {
		scr_speaker("yellow");
		msgsetloc(0, "\\M1* Well^1, y'all keep your eyes out^1. However many y'all gots o' those./%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_80_0");
	}

	return 0;
});
npc_yellow = scr_marker_fromasset(findsprite(spr_yellow_on_ground, undefined, c_white));
npc_yellow.image_speed = 0;
npc_floradinn = scr_marker_fromasset(findsprite(spr_floradin_postflattened, undefined, c_white));
npc_floradinn.image_speed = 0;
npc_umbrella = scr_makenpc_fromasset(findsprite(spr_npc_umbrellayokai, undefined, c_white));
npc_umbrella.dialogue_side = 0;
scr_setnpclogic(npc_umbrella, {
	animspeed: 0
}, function(arg0) {
	with (obj_dw_cliff_yellowcave) {
		umbrellacon = 1;
		global.interact = 1;
	}

	global.choicemsg[0] = stringsetloc("Pay#$1 and#1 F$", "obj_dw_cliff_yellowcave_slash_Other_10_gml_98_0");
	global.choicemsg[1] = stringsetloc("#Don't pay", "obj_dw_cliff_yellowcave_slash_Other_10_gml_99_0");
	scr_speaker("no_name");
	msgsetloc(0, "* Flowery Dollars are totally useless^1, kon-kon^1, kee-kee./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_101_0");
	msgnextloc("* So heavy^1! I'll take them off your hands..^1. for a price./", "obj_dw_cliff_yellowcave_slash_Other_10_gml_102_0");
	msgnext("\\C2 ");
	return 1;
}, function() {
	if (global.choice == 0) {
		if (global.flag[1411] > 0 && global.gold > 0) {
			snd_play(snd_item);
			global.flag[1411] = global.flag[1411] - 1;
			global.gold = global.gold - 1;
			scr_speaker("no_name");
			msgsetloc(0, "* Kon-kon^1, kee-kee^1, little do they know they have a use~/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_113_0");
			msgnextloc("* Yes^1, Flower Castle's Flower Cafe~/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_114_0");
			msgnextloc("* Drink from machine or break with friends all day!/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_115_0");
			msgnextloc("* ..^1. but^1, they'll never know that!/%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_116_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* What the xof!^1? You don't have enough dollars!?/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_119_0");
			msgnextloc("* Oh..^1. you must be a beggar^1, too.../", "obj_dw_cliff_yellowcave_slash_Other_10_gml_120_0");
			msgnextloc("* \\M5Oh..^1. your tail must be as big and fluffy as mine.../%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_121_0");

			if (queue_tail != -1)
				scr_delay_var("queue_tail", true, 2);
		}

		return 0;
	} else {
		msgsetloc(0, "* What are you doing^1, you charlatan!^1? Don't you see!?/", "obj_dw_cliff_yellowcave_slash_Other_10_gml_125_0");
		msgnextloc("* \\M5My big fluffy tail is too big to fit through the door.../", "obj_dw_cliff_yellowcave_slash_Other_10_gml_126_0");
		msgnextloc("* I need to pay to get it shrunk..^1. oh^1, what a predicament...!/%", "obj_dw_cliff_yellowcave_slash_Other_10_gml_127_0");

		if (queue_tail != -1)
			scr_delay_var("queue_tail", true, 2);

		return 0;
	}
});
