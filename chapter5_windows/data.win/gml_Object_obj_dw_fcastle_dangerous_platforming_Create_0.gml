leftplot = 1454;
scr_musicer("flower_castle.ogg", 1);
scr_plat_assetlayer("FLOOR_HIGHLIGHT", true);

with (obj_plat_asset) {
	if (flat)
		fade = 1;
}

phase = 0;

if (global.flag[leftplot] >= 30)
	phase = 1;

if (global.flag[leftplot] >= 31)
	phase = 1.1;

if (global.flag[leftplot] >= 35)
	phase = 2;

if (global.flag[leftplot] >= 40)
	phase = 3;

if (global.flag[leftplot] >= 45)
	phase = 4;

if (global.flag[leftplot] >= 50)
	phase = 5;

if (global.flag[leftplot] >= 100)
	phase = 6;

phase6_bubble_con = 0;
_P6_BUBL_NONE = 0;
_P6_BUBL_SETH = 1;
_P6_BUBL_SHI = 2;
_P6_BUBL_FLOR = 3;
layer_set_visible("NPCs", 0);
layer_set_visible("Camregions", 0);
layer_set_visible("aquacut", 0);
con = 0;
timer = 0;
init = 0;
aqua_con = 0;
having_fun = 0;
funtexttimer = 0;
blue_sequence_con = 0;
__BLUE_SEQ_GUN = 0;
__BLUE_SEQ_RAILS = 20;
__BLUE_SEQ_SOCKS = 30;
__BLUE_SEQ_RIBBON = 40;
var _yellow_info = findspriteinfo(spr_yellow_sit_left_shakehead, undefined);
_yellow_info.sprite_index = spr_yellow_sit_left_shakehead_hatless;
npc_yellow = scr_plat_makeactor_fromasset(_yellow_info);
npc_yellow.timer = 0;
npc_yellow.state = 0;
npc_yellow.bouncecon = 0;
npc_yellow.bouncer = -4;
npc_yellow.image_speed = 0;
npc_yellow.forced_anim = true;
npc_yellow_hat = scr_dark_marker(_yellow_info.x, _yellow_info.y, spr_yellow_sit_left_shakehead_hat);
npc_yellow_hat.timer = 0;
npc_yellow_hat.depth = npc_yellow.depth - 10;
npc_yellow_hat.image_speed = 0;
npc_yellow_hat_b = scr_dark_marker(_yellow_info.x, _yellow_info.y, spr_yellow_sit_left_shakehead_hat);
npc_yellow_hat_b.depth = npc_yellow.depth - 10;
npc_yellow_hat_b.visible = false;
hat_con = 0;
hat_timer = -1;
npc_gun = scr_makenpc_fromasset(findsprite(spr_fyellow_gun));
npc_gun.cooldown = 0;
npc_blue_punish = scr_plat_makeactor_fromasset(findspriteinfo(spr_blue_walk_back));
npc_blue_rails = scr_plat_makeactor_fromasset(findspriteinfo(spr_blue_suspicious));
npc_blue_socks = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_blue_ohno));
npc_blue_ribbons = scr_marker_fromasset(findsprite(spr_blue_walk_r));
npc_blue_ribbons.image_speed = 0;
npc_blue_ribbons.sprite_index = spr_blue_walk_r_unhappy;
npc_punishmentgun_wreck = scr_plat_makeactor_fromasset(findspriteinfo(spr_yellow_punish_gun_debris));
npc_rails_rope = scr_marker_fromasset(findsprite(spr_fcastle_torn_rope));
npc_yellow_socks = scr_marker_fromasset(findsprite(spr_yellow_hat, "NPCs", c_red));
npc_yellow_socks.image_blend = c_white;

with (npc_yellow_socks)
	scr_platswap_init(self);

if (phase == 6) {
	npc_yellow_socks.visible = 0;
	npc_rails_rope.visible = 0;
}

with (npc_punishmentgun_wreck) {
	force_animation(7637);
	sprite_image_index = 1;
	image_speed = 0;
	physics = false;
	gravity = 0;
	entity_gravity = 0;
}

yellow_pan_scene_con = 0;
aqua_seth_scene_con = 0;
yellow_rail_scene_con = 0;

if (phase > 1)
	yellow_pan_scene_con = 3;

npc_yellow_rails = scr_makenpc_fromasset(findsprite(spr_yellow_lie_horizontal, undefined, c_fuchsia));
npc_yellow_rails.marker.image_blend = c_white;
event_user(0);
yellow_bubble = -4;

remove_evidence = function() {
	with (npc_punishmentgun_wreck)
		instance_destroy();

	with (npc_rails_rope)
		instance_destroy();

	with (npc_yellow_socks)
		instance_destroy();
};

remove_npc = function(arg0) {
	with (arg0) {
		instance_destroy();

		with (marker)
			instance_destroy();
	}
};

remove_yellow_markers = function() {
	with (obj_plat_bulletblue_yellowhat)
		instance_destroy();

	yellow_pan_scene_con = -1;
	yellow_rail_scene_con = -1;
	having_fun = -1;

	with (npc_yellow)
		instance_destroy();

	with (npc_yellow_hat)
		instance_destroy();

	with (npc_yellow_hat_b)
		instance_destroy();

	remove_npc(npc_gun);
	remove_npc(npc_yellow_rails);

	with (obj_dw_fcastle_yellow_combat)
		disable();

	with (obj_slashpusher)
		yellow_bouncer = false;
};

remove_blue_markers_stepped = function() {
	var flag = global.flag[1454];

	if (flag >= 42) {
		with (npc_blue_punish)
			instance_destroy();
	}

	if (flag >= 43) {
		with (npc_blue_rails)
			instance_destroy();
	}

	if (flag == 44) {
		with (npc_blue_socks)
			instance_destroy();
	}

	with (obj_slashpusher) {
		if (x > 3940 && x < 4140) {
			closed = true;
			closed_state = 1;
			su_act.blocked = true;
			sprite_index = spr_plat_slashpusher_semiclosed;
		}
	}

	blue_sequence_con = (global.flag[1454] - 40) * 10;
};

remove_blue_markers = function() {
	blue_sequence_con = -1;

	with (npc_blue_punish)
		instance_destroy();

	with (npc_blue_rails)
		instance_destroy();

	with (npc_blue_socks)
		instance_destroy();

	with (npc_blue_ribbons)
		instance_destroy();
};

make_blue_platform = function() {
	with (scr_genmarker("blue_platform")) {
		with (instance_create(x, y, obj_blue_platform)) {
			image_xscale = 0;
			image_yscale = 0;
			scr_lerpvar("image_xscale", 0, 2, 12, -1, "out");
			scr_lerpvar("image_yscale", 0, 2, 12, -1, "out");
		}
	}

	with (scr_genmarker("blue_platform_2")) {
		with (instance_create(x, y, obj_blue_platform)) {
			image_xscale = 0;
			image_yscale = 0;
			scr_lerpvar("image_xscale", 0, 2, 12, -1, "out");
			scr_lerpvar("image_yscale", 0, 2, 12, -1, "out");
		}
	}
};

make_bubble = function(arg0, arg1, arg2, arg3, arg4, arg5, arg6) {
	with (yellow_bubble)
		instance_destroy();

	yellow_bubble = scr_messagebubble(arg5, arg1, arg2, arg0, -2);
	yellow_bubble.xoffset = arg3;
	yellow_bubble.yoffset = arg4;
	yellow_bubble.depth = max(50000, arg0.depth - 1000);
	yellow_bubble.dropColor = merge_color(arg6, c_black, 0.25);
	yellow_bubble.textbubbleColor = merge_color(arg6, c_white, 0.75);
};

npc_seth = -4;
npc_aqua = -4;
npc_papers = -4;
npc_book = -4;
marker_paper = -4;
npc_notevidencepapers = -4;
npc_tracks = -4;
var _tracks = findsprite(spr_dw_fcastle_dangerous_platforming_tracks, "NPCs", undefined, undefined);

if (phase < 6) {
	npc_tracks = scr_makenpc_fromasset(_tracks);

	with (npc_tracks) {
		issolid = false;
		marker.depth += 1000;
		scr_platswap_init(self, false);
	}
}

make_notevidencepapers = function() {
	with (marker_paper)
		instance_destroy();

	var _papers = findsprite(spr_dw_fcastle_dangerous_platforming_papers, "NPCs", undefined, undefined);
	npc_notevidencepapers = scr_makenpc_fromasset(_papers);

	with (npc_notevidencepapers) {
		markerstick = false;
		scr_sizeexact(25, 22);
		x += 18;
		y += 4;
		scr_platswap_init(self, false);
		issolid = false;
		image_speed = 0;
		image_index = 0;

		with (marker) {
			scr_depth();
			depth += 10000;
			image_speed = 0;
			image_index = 0;
		}
	}

	if (sceneitems != -4)
		array_push(sceneitems, npc_notevidencepapers);
};

npcscene1 = function() {
	var _seth = findsprite(spr_seth_drawing, "NPCs", undefined, undefined);
	npc_seth = scr_makenpc_fromasset(_seth);

	with (npc_seth) {
		scr_platswap_init(self, false);
		marker.image_speed = 0.16666666666666666;
		marker.sprite_index = spr_seth_drawing_tongue;
	}

	var _papers = findsprite(spr_dw_fcastle_dangerous_platforming_papers, "NPCs", undefined, undefined);
	marker_paper = scr_marker_fromasset(_papers, npc_seth.marker.depth + 100);
	marker_paper.image_speed = 0;

	with (marker_paper)
		scr_platswap_init(self, false);

	var _aqua = findsprite(spr_enemy_aqua_idle_r, "NPCs", undefined, undefined);
	npc_aqua = scr_makenpc_fromasset(_aqua, undefined);

	with (npc_aqua) {
		marker.sprite_index = spr_enemy_aqua_idle_r_green;
		scr_platswap_init(self, false);
		markerstick = false;
		marker.image_speed = 0.25;
		scr_sizeexact(32, 32);
		x += 20;
		y += 30;
	}

	var _book = findsprite(spr_dw_fcastle_dangerous_platforming_sethbook, "NPCs", undefined, undefined);
	npc_book = scr_makenpc_fromasset(_book, undefined);

	with (npc_book) {
		image_speed = 0;
		scr_platswap_init(self, false);
		shine = instance_create(x + 14, y - 4, obj_marker_fancy);

		with (shine) {
			sprite_index = spr_shine_white;
			image_speed = 0;
			alpha = 1;
			owner = other.id;
			image_alpha = 1;
			scr_size(2, 2);
			scr_depth();
			depth -= 200;
			col = 13471693;
			image_blend = col;
			siner = 0;

			step_func = function() {
				with (owner) {
					if (instance_exists(marker))
						other.depth = marker.depth - 1;
				}

				siner++;
				image_index += 0.16666666666666666;
				var targ = 1 - sign(instance_exists(obj_cutscene_master) + d_ex());
				image_alpha = lerp(image_alpha, ((sin(siner / 15) * 0.25) + 0.8) * targ, 0.2);
				image_blend = merge_color(c_white, col, (sin(siner / 15) * 0.25) + 0.25);
				visible = 1 - array_get(scr_platswap_yscale(), 0);
			};
		}
	}
};

npcscene2 = function() {
	var _papers = findsprite(spr_dw_fcastle_dangerous_platforming_papers, "NPCs", undefined, undefined);
	npc_papers = scr_makenpc_fromasset(_papers, true);

	with (npc_papers) {
		marker.sprite_index = spr_dw_fcastle_dangerous_platforming_papers_track;
		issolid = false;
		image_speed = 0;
		scr_platswap_init(self, false);

		with (marker)
			scr_depth();

		marker.depth += 1000;
		shine = instance_create(x + 14, y - 4, obj_marker_fancy);

		with (shine) {
			sprite_index = spr_shine_white;
			image_speed = 0;
			alpha = 1;
			owner = other.id;
			image_alpha = 1;
			scr_size(2, 2);
			scr_depth();
			depth -= 300;
			col = 13471693;
			image_blend = col;
			siner = 0;

			step_func = function() {
				with (owner) {
					if (instance_exists(marker))
						other.depth = marker.depth - 1;
				}

				siner++;
				image_index += 0.16666666666666666;
				var targ = instance_exists(obj_cutscene_master);
				image_alpha = lerp(image_alpha, ((sin(siner / 15) * 0.25) + 0.8) * !d_ex(), 0.8) * alpha;
				image_blend = merge_color(c_white, col, (sin(siner / 15) * 0.5) + 0.5);
				visible = 1 - array_get(scr_platswap_yscale(), 0);
			};
		}
	}
};

sceneitems = -4;
last_yscale = 0;

if (phase < 3)
	npcscene1();
else if (phase < 6)
	npcscene2();

marker_manager = instance_create(0, 0, obj_plat_marker_sequence_manager);
_ROOM_STATE_FLAG = 1838;
_JUMPS_BIT = 0;
_CHUTE_BIT = 4;
_PAYOFF_BIT = 5;
_aquaandsethbit = 6;
got_payoff = scr_flag_get_ext(_ROOM_STATE_FLAG, _PAYOFF_BIT);
chute_jumps = 0;

chute_loops = function() {
	chute_jumps++;

	if (chute_jumps == 1) {
		if (d_plat_exists(0)) {
			chute_jumps--;
		} else {
			scr_flag_set_ext(_ROOM_STATE_FLAG, _JUMPS_BIT, 1);
			scr_speaker("susie");
			msgsetsubloc(0, "\\E7* C'mon^1! Can't let him ride the slide alone!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_448_0");
			d_make_plat(0, 1);
		}
	}

	if (chute_jumps == 3) {
		if (d_plat_exists(0)) {
			chute_jumps--;
		} else {
			scr_speaker("ralsei");
			msgsetsubloc(0, "\\EK* And get trapped in jail?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_457_0");
			d_make_plat(0, 1);
		}
	}

	if (chute_jumps == 9) {
		if (d_plat_exists(0)) {
			chute_jumps--;
		} else {
			scr_speaker("susie");
			msgsetsubloc(0, "\\EC* Kris^1, the hell are you doing actually.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_466_0");
			d_make_plat(0, 1);
		}
	}
};

wall_jumps = scr_flag_get_ext(_ROOM_STATE_FLAG, _JUMPS_BIT, 4);

wall_jump_loops = function() {
	wall_jumps++;

	if (wall_jumps == 2) {
		if (d_plat_exists(0)) {
			wall_jumps--;
		} else {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E2* We can totally get over that wall.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_481_0");
			d_make_plat(0, 1);
		}
	}

	if (wall_jumps == 4) {
		if (d_plat_exists(0)) {
			wall_jumps--;
		} else {
			scr_speaker("ralsei");
			msgsetsubloc(0, "\\EX* Umm..^1. are we sure this is possible?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_491_0");
			scr_anyface_next("susie", "2");
			msgnextsubloc("\\E2* Will be when we do it.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_493_0");
			d_make_plat(0, 1);
		}
	}

	if (wall_jumps == 8) {
		if (d_plat_exists(0)) {
			wall_jumps--;
		} else {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E7* We almost got over that time.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_502_0");
			scr_anyface_next("ralsei", "X");
			msgnextsubloc("\\EX* (No we didn't...)", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_504_0");
			d_make_plat(0, 1);
		}
	}

	if (wall_jumps == 11) {
		if (d_plat_exists(0)) {
			wall_jumps--;
		} else {
			scr_speaker("ralsei");
			msgsetsubloc(0, "\\EQ* Ummm^1, maybe there's another way?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_514_0");
			scr_anyface_next("susie", "7");
			msgnextsubloc("\\E7* Yeah but look how close we got.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_516_0");
			d_make_plat(0, 1);
		}
	}

	if (wall_jumps == 14) {
		if (d_plat_exists(0)) {
			wall_jumps--;
		} else {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E4* K^1, this is impossible.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_526_0");
			scr_anyface_next("ralsei", "Q");
			msgnextsubloc("\\EQ* Seemingly so.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_528_0");
			d_make_plat(0, 1);
		}
	}

	if (wall_jumps <= 15)
		scr_flag_set_ext(_ROOM_STATE_FLAG, _JUMPS_BIT, wall_jumps, 4);
};

if (global.flag[1454] < 40) {
	marker_manager.register_event(255, 2, chute_loops);
	marker_manager.register_event(65280, 2, wall_jump_loops);
}

var didAquaAndSethScene = scr_get_bitmask_value(global.flag[_ROOM_STATE_FLAG], _aquaandsethbit);
show_debug_message_concat("_aquaandsethbit=", didAquaAndSethScene);

if (phase < 3 && didAquaAndSethScene) {
	with (npc_seth) {
		with (marker)
			instance_destroy();

		with (mysolid)
			instance_destroy();

		instance_destroy();
	}

	with (npc_aqua) {
		with (marker)
			instance_destroy();

		with (mysolid)
			instance_destroy();

		instance_destroy();
	}

	make_notevidencepapers();
}

npc_sign = -4;
npc_seth_atgun = -4;
npc_shi = -4;
npc_flora = -4;
npc_flora_hat = -4;
npc_sign = scr_makenpc_fromasset(findsprite(spr_npc_sign, "NPCs", c_red));
npc_sign.marker.image_blend = c_white;

with (npc_sign)
	scr_platswap_init(self);

scr_setnpclogic(npc_sign, {}, function(arg0) {
	scr_speaker("no_name");
	msgsetloc(0, "* (The Cowboy's in a pinch now^1! Asgore^1, look carefully!)/", "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_579_0");
	msgnextloc("* (This exciting show is Yellow's finest hour...!)/%", "obj_dw_fcastle_dangerous_platforming_slash_Create_0_gml_580_0");
});

if (phase == 6) {
	npc_seth_atgun = scr_marker_fromasset(findsprite(spr_seth_shakehead));

	with (npc_seth_atgun)
		scr_platswap_init(self);

	npc_shi = scr_marker_fromasset(findsprite(spr_scarecrow_idle_tied));

	with (npc_shi) {
		y_plat_offset = 4;
		scr_platswap_init(self);
	}

	npc_flora = scr_marker_fromasset(findsprite(spr_floradin_postflattened));

	with (npc_flora)
		scr_platswap_init(self);

	npc_flora_hat = scr_marker_fromasset(findsprite(spr_yellow_hat, "NPCs", c_lime));
	npc_flora_hat.image_blend = c_white;
}
