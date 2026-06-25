if (!init) {
	init = 1;

	with (obj_falling_leaf_area)
		no_leafling = no_leafling || other.no_leafling_spawn;

	with (obj_plat_pinatabell)
		on_hit = other.on_bell_hit;

	if (global.start_in_platmode != 0) {
		with (npc_floradinn)
			y += 80;
	}
}

if (encounterstate == 0 && i_ex(obj_battlecontroller)) {
	encounterstate = 1;
} else if (encounterstate == 1 && i_ex(obj_battlecontroller) && obj_battlecontroller.bp <= 0) {
	encounterstate = 2;
	var target = 1198;
	var close = -4;
	var closedist = 9999999999;

	with (obj_plat_twirlflower) {
		var dist = point_distance(x, y, target.x, target.y);

		if (dist < closedist) {
			close = self;
			closedist = dist;
		}
	}

	var diffx = [target.x];
	var diffy = [target.y];

	with (target) {
		x = close.x;
		y = close.y - (0.5 * target.sprite_height);
	}

	camlerp = 10;

	with (obj_tensionbar)
		visible = 0;

	diffx[0] = target.x - diffx[0];
	diffy[0] = target.y - diffy[0];

	with (obj_caterpillarchara) {
		var lastx = x;
		var lasty = y;
		x = target.x;
		y = (target.y + (0.5 * target.sprite_height)) - (0.5 * sprite_height);
		array_push(diffx, 0);
		array_push(diffy, 0);
	}

	for (var i = 0; i <= 2; i++) {
		global.heromakex[i] += diffx[0];
		global.heromakey[i] += diffy[0];
	}

	camerax_set(target.x - 320);
	cameray_set(target.y - 240);
}

if (camlerp >= 0) {
	camlerp--;

	with (obj_plat_camera) {
		x = lerp(x, obj_plat_player.x, 0.1 * (10 - other.camlerp));
		y = lerp(y, obj_plat_player.y, 0.1 * (10 - other.camlerp));
	}

	if (camlerp == 0) {
		if (talkcon == 1)
			talkcon = 2;
	}
}

scr_get_plat_followers();

if (plat_susie == -4)
	exit;

if (talkcon == 0) {
	talkcontimer++;

	if (talkcontimer >= 15) {
		talkcontimer = 0;
		scr_flag_set_ext(room_flag, susie_comment_flagbit, 1, 2);
		talkcon = 1;
		scr_speaker("susie");
		msgsetsubloc(0, "\\EN* The sunset's beautiful.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_twirlflowerplatforming_slash_Step_0_gml_97_0");
		msgnextsubloc("\\ES* If only Noelle..^1. could see this.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_twirlflowerplatforming_slash_Step_0_gml_98_0");
		d_make_plat(0, 7);
	}
}

if (talkcon == 2) {
	if (scr_trigcheck_ext("suncomment", 910)) {
		talkcon = -1;
		scr_speaker("susie");
		msgsetsubloc(0, "\\E6* (How is there a sun in the Dark World^1, anyway...?)", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_twirlflowerplatforming_slash_Step_0_gml_107_0");
		d_make_plat(0, 7);
		scr_flag_set_ext(room_flag, susie_comment_flagbit, 2, 2);
	}
}

if (worthitcon > 0) {
	if ((worthitcon % 2) == 1) {
		with (obj_plat_player) {
			if (grounded) {
				other.worthitcon--;
			} else if (fallen_in_pit) {
				other.worthitcon++;

				if (!d_plat_exists(0)) {
					if (other.worthitcon == 2) {
						scr_speaker("susie");
						msgsetsubloc(0, "\\E7* Worth.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_twirlflowerplatforming_slash_Step_0_gml_124_0");
						d_make_plat(0, 0, undefined, undefined, 1);
					} else if (other.worthitcon == 4) {
						scr_speaker("susie");
						msgsetsubloc(0, "\\E9* Double super worth.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_twirlflowerplatforming_slash_Step_0_gml_128_0");
						d_make_plat(0, 0, undefined, undefined, 1);
					}
				}
			}
		}
	}
}

if (floracon == 0 && instance_exists(npc_floradinn)) {
	if (!npc_floradinn.init) {
		with (npc_floradinn) {
			scr_plat_depthcast();
			init = 1;
		}
	}

	if (scr_trigcheck_ext("floradinn_talk", 910)) {
		floracon = 1;
		var flora_msg = stringsetloc("This is#the only slope...#I'm obsessed with it.", "obj_dw_cliff_twirlflowerplatforming_slash_Step_0_gml_143_0");
		make_flora_bubble(flora_msg);
	}
}

with (npc_floradinn) {
	scr_plat_depthcast();
	init = 1;
}
