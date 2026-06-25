layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
layer_set_visible("CUTSCENE_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
laddermark = scr_marker_fromasset(findsprite(spr_dw_castle_ralsei_ladder));
trapdoormark = scr_marker_fromasset(findsprite(spr_dw_fcastle_foyer_trapdoor, undefined, c_blue));
trapdoormark2 = scr_marker_fromasset(findsprite(spr_dw_fcastle_foyer_trapdoor, undefined, c_red));
trapdoormark3 = scr_marker_fromasset(findsprite(spr_dw_fcastle_foyer_trapdoor, undefined, c_lime));
last_holding = false;

with (laddermark) {
	visible = global.plot < 405;
	depth = 1000120;
}

with (trapdoormark) {
	image_index = global.plot < 405;
	depth = 1000110;
	image_speed = 0;
	image_blend = c_white;
}

with (trapdoormark2) {
	image_index = 0;
	depth = 1000110;
	image_speed = 0;
	image_blend = c_white;
}

with (trapdoormark3) {
	image_index = 0;
	depth = 1000110;
	image_speed = 0;
	image_blend = c_white;
}

trapdoor_layer = layer_get_id("TILES_TrapdoorForeground");

if (global.plot >= 405)
	layer_depth(trapdoor_layer, 1000150);

surface_position_marker = -4;
do_surface_draw = false;
draw_surface_0 = -4;
draw_surface_1 = -4;
draw_surface_mask = -4;
left_bush_new_state = 0;
right_bush_new_state = 0;
merge_surface = -4;
myinteract = 0;
holding_watering_can = false;
bushinteract_l = instance_create(0, 0, obj_interactable);
bushinteract_c = instance_create(0, 0, obj_interactable);
bushinteract_r = instance_create(0, 0, obj_interactable);
bush_talked = false;

talk_bush = function() {
	if (!bush_talked) {
		scr_speaker("ralsei");
		msgsetloc(0, "\\En* Well..^1. I suppose THIS is blocking the way./", "obj_dw_fcastle_foyer_slash_Create_0_gml_61_0");
		msgnextloc("\\EQ* Perhaps if we reach the scissors on each side^1, we could...?/", "obj_dw_fcastle_foyer_slash_Create_0_gml_62_0");
		msgnextloc("\\EK* Ummm..^1. get rid of it?/%", "obj_dw_fcastle_foyer_slash_Create_0_gml_63_0");
		d_make();
		bush_talked = true;
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\E7* Dude we should have one of these of us./%", "obj_dw_fcastle_foyer_slash_Create_0_gml_68_0");
		d_make();
	}
};

sproutinteract = instance_create(0, 0, obj_interactable);

with (sproutinteract) {
	talked = 0;
	manager = other;
	sprite_index = spr_debug_40x40;
	image_alpha = 0;

	on_interact = function() {
		manager.myinteract = 3;
		global.interact = 1;

		if (!talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* (Sprout.)/%", "obj_dw_fcastle_foyer_slash_Create_0_gml_84_0");
			d_make();
			talked = true;
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* (It's immobile.)/%", "obj_dw_fcastle_foyer_slash_Create_0_gml_89_0");
			d_make();
		}
	};
}

npc_sign = scr_makenpc_fromasset(findsprite(spr_dw_fcastle_foyer_sign, "NPCs"));

if (global.lang == "ja") {
	with (npc_sign)
		marker.sprite_index = spr_dw_fcastle_foyer_sign_ja;
}

scr_setnpclogic(npc_sign, {
	animspeed: 0
}, function(arg0) {
	if (holding_watering_can)
		return -1;

	if (arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* (Flower Cafe.)/", "obj_dw_fcastle_foyer_slash_Create_0_gml_102_0");
		msgnextloc("* (Have a long heart and it'll be opened proportionally.)/%", "obj_dw_fcastle_foyer_slash_Create_0_gml_103_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (Flowers blooms in your heart.)/", "obj_dw_fcastle_foyer_slash_Create_0_gml_106_0");
		msgnextloc("* (Flower Cafe^1, open as long as your heart is.)/%", "obj_dw_fcastle_foyer_slash_Create_0_gml_107_0");
	}
});
left_bush = scr_marker_fromasset(findsprite(spr_fcastle_foyer_bush_left));
right_bush = scr_marker_fromasset(findsprite(spr_fcastle_foyer_bush_right));
center_bush = scr_marker_fromasset(findsprite(spr_fcastle_foyer_bush_center));
c_bush_hands = instance_create(center_bush.x, center_bush.y, obj_marker);

with (c_bush_hands) {
	scr_darksize();
	y -= 56;
	sprite_index = spr_fcastle_foyer_bush_center_hands;
	image_speed = 0;
	scr_depth(self, 400);
}

left_legs_scale = 1;
right_legs_scale = 1;
c_bush_legs_l = instance_create(center_bush.x, center_bush.y, obj_marker);

with (c_bush_legs_l) {
	scr_darksize();
	x -= 32;
	y += 54;
	sprite_index = spr_fcastle_foyer_bush_center_legs;
	image_index = 0;
	image_speed = 0;
	scr_depth(self);
}

c_bush_legs_r = instance_create(center_bush.x, center_bush.y, obj_marker);

with (c_bush_legs_r) {
	scr_darksize();
	x += 32;
	y += 54;
	sprite_index = spr_fcastle_foyer_bush_center_legs;
	image_index = 1;
	image_speed = 0;
	scr_depth(self);
}

is_new_mode = true;
left_bush_state = 0;
right_bush_state = 0;
leftsolid = -4;
centersolid = -4;
rightsolid = -4;
legsolid = -4;

initialize_draw_buffers = function(arg0) {
	if (surface_exists(draw_surface_0))
		surface_free(draw_surface_0);

	if (surface_exists(draw_surface_1))
		surface_free(draw_surface_1);

	if (surface_exists(draw_surface_mask))
		surface_free(draw_surface_mask);

	do_surface_draw = true;
	draw_surface_mask = surface_create(280, 150);

	if (arg0 == 0)
		left_bush_new_state = 1;

	if (arg0 == 1)
		right_bush_new_state = 1;
};

stop_draw_buffers = function() {
	do_surface_draw = false;
	left_bush_state = left_bush_new_state;
	right_bush_state = right_bush_new_state;

	if (left_bush_state == 1 && right_bush_state == 0) {
		left_bush.image_index = 1;
		center_bush.image_index = 2;
	}

	if (left_bush_state == 0 && right_bush_state == 1) {
		right_bush.image_index = 1;
		center_bush.image_index = 1;
	}

	if (left_bush_state == 1 && right_bush_state == 1) {
		left_bush.image_index = 1;
		right_bush.image_index = 1;
		center_bush.image_alpha = 0;
	}

	left_bush.visible = !do_surface_draw;
	center_bush.visible = !do_surface_draw;
	right_bush.visible = !do_surface_draw;
	c_bush_hands.image_index = center_bush.image_index;
	c_bush_hands.image_alpha = center_bush.image_alpha;
	c_bush_hands.visible = center_bush.visible;
	c_bush_legs_l.visible = center_bush.visible;
	c_bush_legs_l.image_alpha = center_bush.image_alpha;
	c_bush_legs_r.visible = center_bush.visible;
	c_bush_legs_r.image_alpha = center_bush.image_alpha;
	bigbush_left.visible = left_bush_state == 1;
	bigbush_right.visible = right_bush_state == 1;
	bigbush_left.image_alpha = left_bush_state == 1;
	bigbush_right.image_alpha = right_bush_state == 1;

	if (left_bush_state == 1) {
		with (leftsolid)
			instance_destroy();
	}

	if (right_bush_state == 1) {
		with (rightsolid)
			instance_destroy();
	}

	if (left_bush_state == 1 && right_bush_state == 1) {
		with (centersolid)
			instance_destroy();
	}
};

door = -4;
vines = -4;
flowers = [];
sproutmarker = -4;
sproutcon = 0;
sprouttimer = 0;
sproutsound = undefined;
sproutsound2 = undefined;

if (is_new_mode) {
	left_bush.image_speed = 0;
	center_bush.image_speed = 0;
	right_bush.image_speed = 0;

	with (left_bush)
		scr_depth(self, -200);

	with (center_bush)
		scr_depth(self, -20);

	with (right_bush)
		scr_depth(self, -200);

	leftsolid = instance_create(left_bush.x - 80, left_bush.y - 40, obj_solidblocksized);
	leftsolid.image_xscale = 3.5;
	leftsolid.image_yscale = 4.5;
	centersolid = instance_create(left_bush.x + 90, left_bush.y + 50, obj_solidblocksized);
	centersolid.image_xscale = 3;
	centersolid.image_yscale = 1.5;
	rightsolid = instance_create(left_bush.x + 240, left_bush.y - 40, obj_solidblocksized);
	rightsolid.image_xscale = 3.5;
	rightsolid.image_yscale = 4.5;
}

on_water_stop = function() {
	if (sproutsound != undefined)
		snd_volume(sproutsound, 0, 1);

	if (sproutsound2 != undefined)
		snd_volume(sproutsound2, 0, 1);
};

wet_zone = -4;

on_water_sprout = function(arg0 = false) {
	if (arg0) {
		if (sproutsound == undefined)
			sproutsound = snd_loop(snd_board_lift);
		else
			snd_volume(sproutsound, 1, 1);
	}

	if (sproutsound2 == undefined)
		sproutsound2 = snd_loop(snd_rain_short);
	else
		snd_volume(sproutsound2, 1, 1);

	if (!arg0)
		exit;

	if (wet_zone == -4 && instance_exists(sproutmarker)) {
		wet_zone = instance_create(sproutmarker.x, sproutmarker.y - 26, obj_marker);

		with (wet_zone) {
			depth = 900200;
			sprite_index = spr_circle_256_aa;
			image_blend = c_gray;
			image_xscale = 0;
			image_yscale = 0;
		}
	}

	with (wet_zone) {
		image_alpha = scr_approach(image_alpha, 0.3, 0.03);
		image_xscale = scr_approach(image_xscale, 0.5, 0.05);
		image_yscale = scr_approach(image_yscale, 0.2, 0.02);
	}

	with (sproutmarker) {
		y -= 16;

		with (scr_afterimage_monochrome(16777215, true)) {
			image_alpha = 0.2;
			scr_lerpvar("image_xscale", image_xscale, image_xscale + 2.5, 4);
			scr_lerpvar("image_yscale", image_yscale, image_yscale + 2.5, 4);
			scr_lerpvar("y", y, y + (2.5 * image_yscale), 4);
			depth = other.depth + 1;
		}

		y += 16;
	}

	sprouttimer += 1;
	snd_pitch(sproutsound, (sprouttimer + 10) / 100);
};

if (global.plot >= 430)
	sproutcon = 2;

with (bushinteract_l) {
	talked = 0;
	sprite_index = spr_debug_40x40;
	manager = other;

	on_interact = function() {
		manager.myinteract = 3;
		global.interact = 1;
		manager.talk_bush();
		talked = true;
	};

	visible = 0;
	image_xscale = 3.8;
	image_yscale = 2;
}

with (bushinteract_c) {
	talked = 0;
	manager = other;
	sprite_index = spr_debug_40x40;

	on_interact = function() {
		manager.myinteract = 3;
		global.interact = 1;
		manager.talk_bush();
		talked = true;
	};

	visible = 0;
	image_xscale = 3;
	image_yscale = 2;
}

with (bushinteract_r) {
	talked = 0;
	manager = other;
	sprite_index = spr_debug_40x40;

	on_interact = function() {
		manager.myinteract = 3;
		global.interact = 1;
		manager.talk_bush();
		talked = true;
	};

	visible = 0;
	image_xscale = 3.8;
	image_yscale = 2;
}

bigbush_left = scr_marker_fromasset(findsprite(spr_bigbush_foyer, "CUTSCENE_ASSETS", c_lime));
bigbush_right = scr_marker_fromasset(findsprite(spr_bigbush_foyer, "CUTSCENE_ASSETS", c_red));

with (bigbush_left) {
	scr_depth(self, -40);
	x -= 2;
	image_blend = c_white;
}

with (bigbush_right) {
	x -= 4;
	scr_depth(self, -40);
	image_blend = c_white;
}

npc_green = scr_marker_fromasset(findsprite(spr_enemy_green_walk, "NPCs"));
npc_green.image_speed = 0;
npc_green.flower = -4;
show_green = false;
green_excl = instance_create(npc_green.x - 160, npc_green.y - 20, obj_marker);

with (green_excl)
	visible = 0;

green_come_onscreen = function(arg0) {
	show_green = true;

	with (obj_castlereflect_manager)
		add_reflection(other.npc_green);

	with (npc_green) {
		if (arg0) {
			x = xstart - 160;
		} else {
			image_speed = 0.25;
			scr_lerpvar("x", xstart, xstart - 160, 40);
			scr_delay_var("image_index", 0, 40);
			scr_delay_var("image_speed", 0, 40);
		}
	}
};

water_green = function() {
	with (npc_green) {
		if (flower == -4) {
			flower = instance_create(mean(bbox_left, bbox_right) - 40, y - 16, obj_marker);

			with (flower) {
				sprite_index = spr_ralsei_flower_only;
				scr_darksize();
				depth = other.depth + 1;
				image_speed = 0;
				scr_lerpvar("image_index", 0, 6, 12);
				snd_play(snd_harp_strum, 1, 1.1);

				if (other.hspeed == 4) {
					x += 80;
					image_xscale *= -1;
					hspeed = 4;
				}
			}
		}
	}
};

green_leave = function() {
	show_green = false;

	with (npc_green) {
		sprite_index = spr_enemy_green_walk_right;
		image_speed = 0.25;
		hspeed = 4;

		with (flower) {
			x += 80;
			image_xscale *= -1;
			hspeed = 4;
		}
	}
};

if (global.plot >= 405 && global.entrance != 2 && (global.flag[1455] < 70 || global.flag[1455] >= 100)) {
	var ok = function(arg0) {
		if (arg0 == 1810)
			return true;

		if (arg0 == 1812 && global.flag[1812] && global.flag[672] == -1)
			return -2;

		if (arg0 == 1811 && global.flag[1811] && (global.flag[672] == -1 || global.flag[673] == -1 || global.flag[1906] == -1))
			return -2;

		if (arg0 == 1814 && global.flag[1814] && global.flag[675] == -1)
			return -2;

		if (arg0 == 1813 && global.flag[1813] && global.flag[677] == -1)
			return -2;

		if (arg0 == 1815 && global.flag[1815] && (global.flag[672] == -1 || global.flag[676] == -1))
			return -2;

		if (global.flag[arg0] == 1)
			return 1;
		else
			return -1;
	};

	var previousresult = [];

	for (var i = 0; i < 7; i++)
		array_push(previousresult, scr_flag_get_ext(1856, i, 2));

	var flowerlegend = [1811, 1812, 1813, 1810, 1814, 1815, 1816];
	var currentresult = [];

	for (var i = 0; i < array_length(flowerlegend); i++) {
		var check = ok(flowerlegend[i]);

		if (check == 1)
			array_push(currentresult, 1);
		else
			array_push(currentresult, 0);
	}

	for (var i = 0; i < array_length(currentresult); i++) {
		if (previousresult[i] != currentresult[i]) {
			if (currentresult[i] == 1) {
				show_green = true;
				break;
			}
		}
	}
}

if (global.entrance == 6) {
	if (global.plot < 405) {
		con = 1;
		global.interact = 1;
		global.plot = 405;

		with (obj_border_controller)
			hide_border();
	}
}

depth_layers = [];

sort_layers = function() {
	if (!instance_exists(obj_mainchara))
		exit;

	var holding = false;

	with (obj_wateringcan_pedestal_huge)
		holding = con != 0 && !watering_can_gone;

	for (var i = 0; i < array_length(depth_layers); i++) {
		var _dl = depth_layers[i];
		layer_depth(_dl[0], (obj_mainchara.depth > _dl[1] && holding) ? _dl[1] : _dl[2]);
	}

	with (obj_castlereflect) {
		if (holding && specialdepth == 900010) {
			specialdepth = 87559;
			depth = specialdepth;
		} else if (!holding && specialdepth == 87559) {
			specialdepth = 900010;
			depth = specialdepth;
		}
	}
};

add_depth_layer = function(arg0, arg1, arg2) {
	array_push(depth_layers, [layer_get_id(arg0), arg1, arg2]);
};

add_depth_layer("BLACK", 89562, 1000001);
add_depth_layer("TILES_Depth89560", 89560, 1000000);
add_depth_layer("TILES_Depth87560", 87560, 900011);
add_depth_layer("TILES_Depth87558", 87558, 89210);
add_depth_layer("TILES_Depth86360", 86360, 86410);

if (global.plot >= 405) {
	with (obj_border_controller) {
		set_border(border_dw_castle_right);
		show_border();
	}
}
