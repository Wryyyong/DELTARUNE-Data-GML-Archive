if (simple)
	exit;

switch (talkcon) {
	case 0:
		break;

	case 1:
		with (obj_dw_cliff_seth_miniboss)
			peek_out(npc_seth, 140);

		with (npc_seth)
			force_animation(6544, 140);

		scr_speaker("seth");
		msgsetsubloc(0, "~1* Haha^1! These unread fools can't~2even reach my glasses!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_24_0");
		d_make_plat(0, 1);
		break;

	case 2:
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EJ* (Kris^1, try acting with ~1.)", scr_get_input_name(6), (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_31_0");
		d_make_plat(0, 1, undefined, undefined, 1);
		break;

	case 3:
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EK* Or^1, um^1, not ACTing is okay^1, too.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_38_0");
		d_make_plat(0, 1);
		break;

	case 4:
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EK* S-Susie^1, what do you think?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_45_0");
		d_make_plat(0, 1, undefined, undefined, 1);
		break;

	case 5:
		scr_speaker("susie");
		msgsetsubloc(0, "\\E2* Kris obviously has a strat.\nI trust 'em.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_52_0");
		d_make_plat(0, 1);
		break;

	case 6:
		scr_speaker("susie");
		msgsetsubloc(0, "\\EK* Kris^1, your strat sucks.\nBut I trust you.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_59_0");
		d_make_plat(0, 1);
		break;

	case 7:
		scr_speaker("susie");
		msgsetsubloc(0, "\\EC* Kris^1, your strat super sucks.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_66_0");
		d_make_plat(0, 1, undefined, undefined, 1);
		break;

	case 8:
		scr_speaker("susie");
		msgsetsubloc(0, "\\EH* Kris^1, your strat super mega sucks.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_73_0");
		d_make_plat(0, 1);
		break;

	case 10:
		with (obj_dw_cliff_seth_miniboss)
			peek_out(npc_seth, 140);

		with (npc_seth)
			force_animation(6544, 140);

		scr_speaker("seth");
		msgsetsubloc(0, "~1* Ha^1! You think one hit is enough!?", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_82_0");
		d_make_plat(0, 2, undefined, undefined, 1);
		break;

	case 11:
		scr_speaker("seth");
		msgsetsubloc(0, "~1* Ha^1! You can't use Rude Buster forever!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_89_0");
		d_make_plat(0, 2);
		rude_buster_use_cooldown = 250;
		break;

	case 12:
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EJ* Kris^1, maybe my ACT can help...?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_98_0");
		d_make_plat(0, 2);
		break;

	case 13:
		scr_speaker("susie");
		msgsetsubloc(0, "\\E2* Kris^1, let's use Rude Buster forever.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_105_0");
		d_make_plat(0, 2);
		break;

	case 15:
		with (obj_dw_cliff_seth_miniboss) {
			peek_out(npc_aqua, 130);

			with (npc_aqua)
				force_animation(3338, 130);

			scr_script_delayed(seth_peek_delay, 130);
		}

		if (stood_on_ralsei) {
			rude_buster_use_cooldown = -1;
			scr_speaker("aqua");
			msgsetsubloc(0, "~1* Uuu^1, Kris and Ralsei^1! So cool!", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_118_0");
			scr_anyface_next("seth", 0);
			msgnextsubloc("~1* STOP COMPLIMENTING THEM!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_120_0");
		} else {
			rude_buster_use_cooldown = -1;
			scr_speaker("aqua");
			msgsetsubloc(0, "~1* Uu^1, Kris^1! Stand on him and attack!", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_123_0");
			scr_anyface_next("seth", 0);
			msgnextsubloc("~1* DON'T GIVE THEM ADVICE!!!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_125_0");
		}

		d_make_plat(0, 3, undefined, undefined, 1);
		break;

	case 16:
		scr_speaker("susie");
		msgsetsubloc(0, "\\E2* Kris^1, don't leave Ralsei hanging^1. Heh.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_133_0");
		d_make_plat(0, 3);
		break;

	case 20:
		with (obj_dw_cliff_seth_miniboss) {
			peek_out(npc_aqua, 120);
			peek_out(npc_seth, 120);
		}

		with (npc_seth) {
			force_animation(6620, 120);
			scr_var_delayed("x", x, 120);
			x -= (6 * image_xscale);
		}

		with (npc_aqua)
			force_animation(3338);

		scr_speaker("seth");
		msgsetsubloc(0, "\\cs~1* Aqua^1, double swipe^1! \\ca* Uuu^1, okay!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", "obj_plat_enm_sethglasses_miniboss_slash_Other_20_gml_150_0");
		d_make_plat(0, 4, undefined, undefined, 1);
		break;
}
