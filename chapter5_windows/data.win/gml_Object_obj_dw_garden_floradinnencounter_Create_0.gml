layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
doing_the_intro = false;
layer_set_visible("NPCs", 0);
visible = true;
global.pre_hospital_room = 122;
global.pre_hospital_entrance = 4;

if (layer_exists("ASSETS_Flowers")) {
	var daspritez = [];
	layer_set_visible("ASSETS_Flowers", false);
	var elements = layer_get_all_elements("ASSETS_Flowers");

	for (var j = 0; j < array_length(elements); j++) {
		if (layer_get_element_type(elements[j]) == 4) {
			var spr = elements[j];
			var sprinfo = {
				sprite_index: layer_sprite_get_sprite(spr),
				image_index: layer_sprite_get_index(spr),
				image_speed: layer_sprite_get_speed(spr),
				image_xscale: layer_sprite_get_xscale(spr),
				image_yscale: layer_sprite_get_yscale(spr),
				image_angle: layer_sprite_get_angle(spr),
				image_blend: layer_sprite_get_blend(spr),
				image_alpha: layer_sprite_get_alpha(spr),
				x: layer_sprite_get_x(spr),
				y: layer_sprite_get_y(spr)
			};
			array_push(daspritez, sprinfo);
		}
	}

	for (var i = 0; i < array_length(daspritez); i++) {
		var spr = daspritez[i];
		scr_marker_ext(scr_even(spr.x), scr_even(spr.y), spr.sprite_index, spr.image_xscale, spr.image_yscale, spr.image_angle, spr.image_index, spr.image_blend, undefined, 1, undefined, spr.image_alpha);
	}
}

npc_floradinn_bush = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_bush, "NPCs", c_red));
npc_floradinn_bush.marker.image_blend = c_white;
npc_floradinn_marker = -4;
npc_floradinn_enemy = -4;
encounterflag = 1483;
npc_floradinn_bush_left = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_bush, "NPCs", c_lime));
npc_floradinn_bush_left.marker.image_blend = c_white;
npc_floradinn_bush_left.issolid = false;
npc_floradinn_bush_left.watered = false;
npc_floradinn_bush_right = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_bush, "NPCs", c_blue));
npc_floradinn_bush_right.marker.image_blend = c_white;
npc_floradinn_bush_right.issolid = false;
npc_floradinn_bush_right.watered = false;

npc_floradinn_bush_left.can_water = function() {
	return !npc_floradinn_bush_left.watered;
};

npc_floradinn_bush_left.draw_watering_reticle = function() {
	with (obj_dw_garden_floradinnencounter.npc_floradinn_bush_left.marker)
		scr_draw_outline(2, 16776960, 1);
};

npc_floradinn_bush_right.can_water = function() {
	return !npc_floradinn_bush_right.watered;
};

npc_floradinn_bush_right.draw_watering_reticle = function() {
	with (obj_dw_garden_floradinnencounter.npc_floradinn_bush_right.marker)
		scr_draw_outline(2, 16776960, 1);
};

event_user(0);
encountercon = 0;

if (global.flag[1483] == 1) {
	encountercon = -1;

	with (npc_floradinn_bush) {
		y -= 10000;

		with (marker)
			visible = 0;
	}
}

waiting_exit = false;

if (scr_flag_get(1410) == 1) {
	with (obj_blocktree_bg)
		instance_change(obj_blocktree_pink_bg, true);

	layer_set_visible(layer_get_id("TILES_GRASS"), false);
	view_visible[1] = false;
}

var loc1 = findspriteinfo(spr_enemy_floradin, "NPCs");
startpoint = loc1.x + 426.6666666666667;
blockercon = 0;
flNPC = -4;
flBush = -4;

makeBlocker = function() {
	blockercon = 20;
	var loc0 = findsprite(spr_enemy_floradin_bush, "NPCs", #BAD6FF);
	var loc1 = findsprite(spr_enemy_floradin, "NPCs");

	if (!instance_exists(flBush)) {
		flBush = scr_marker_fromasset(loc0, undefined, 1);
		flBush.image_blend = c_white;
	}

	if (!instance_exists(flNPC)) {
		flNPC = scr_makenpc_fromasset(loc1);
		flNPC.watered = false;

		flNPC.can_water = function() {
			return !flNPC.watered;
		};

		flNPC.draw_watering_reticle = function() {
			with (obj_dw_garden_floradinnencounter.flNPC.marker)
				scr_draw_outline(2, 16776960, 1);
		};
	}
};

water_floradinn_blocker = function() {
	with (flNPC) {
		if (!watered) {
			watered = true;

			with (marker) {
				flowermarker = instance_create(mean(bbox_left, bbox_right) - 20, y - 12, obj_marker);

				with (flowermarker) {
					sprite_index = spr_ralsei_flower_only;
					scr_darksize();
					depth = other.depth - 1;
					image_speed = 0;
					scr_lerpvar("image_index", 0, 6, 12);
					snd_play(snd_harp_strum, 1, 1.1);
				}
			}
		}
	}
};

water_floradinn_left = function() {
	with (npc_floradinn_bush_left) {
		if (!watered) {
			watered = true;

			if (!talked) {
				snd_play(snd_wing);
				sprite_index = spr_enemy_floradin;
				marker.sprite_index = spr_enemy_floradin;
				markerstick = false;
				marker.x += 18;
				marker.y += 12;

				with (obj_dw_garden_floradinnencounter) {
					var _leaf_spawner = instance_create(npc_floradinn_bush_left.x + 48, npc_floradinn_bush_left.y, obj_leaf_confetti);
					var _bush = npc_floradinn_bush_left.marker;

					with (_leaf_spawner)
						scr_spritematch(_bush);

					_leaf_spawner.y += 10;
					_leaf_spawner.direction = 270;
					_leaf_spawner.spread = 170;
					_leaf_spawner.count = 9;
					_leaf_spawner.visible = false;
					_leaf_spawner.strength = 0.6;
					_leaf_spawner.depth = _bush.depth + 10;
					waiting_exit = true;
				}
			}

			with (marker) {
				flowermarker = instance_create(mean(bbox_left, bbox_right) - 20, y - 12, obj_marker);

				with (flowermarker) {
					sprite_index = spr_ralsei_flower_only;
					scr_darksize();
					depth = other.depth - 1;
					image_speed = 0;
					scr_lerpvar("image_index", 0, 6, 12);
					snd_play(snd_harp_strum, 1, 1.1);
				}
			}
		}
	}
};

water_floradinn_right = function() {
	with (npc_floradinn_bush_right) {
		if (!watered) {
			watered = true;

			if (!talked) {
				snd_play(snd_wing);
				sprite_index = spr_enemy_floradin;
				marker.sprite_index = spr_enemy_floradin;
				markerstick = false;
				marker.x += 18;
				marker.y += 12;

				with (obj_dw_garden_floradinnencounter) {
					var _leaf_spawner = instance_create(npc_floradinn_bush_right.x + 48, npc_floradinn_bush_right.y, obj_leaf_confetti);
					var _bush = npc_floradinn_bush_right.marker;

					with (_leaf_spawner)
						scr_spritematch(_bush);

					_leaf_spawner.y += 10;
					_leaf_spawner.direction = 270;
					_leaf_spawner.spread = 170;
					_leaf_spawner.count = 9;
					_leaf_spawner.visible = false;
					_leaf_spawner.strength = 0.6;
					_leaf_spawner.depth = _bush.depth + 10;
					waiting_exit = true;
				}
			}

			with (marker) {
				flowermarker = instance_create(mean(bbox_left, bbox_right) - 20, y - 12, obj_marker);

				with (flowermarker) {
					sprite_index = spr_ralsei_flower_only;
					scr_darksize();
					depth = other.depth - 1;
					image_speed = 0;
					scr_lerpvar("image_index", 0, 6, 12);
					snd_play(snd_harp_strum, 1, 1.1);
				}
			}
		}
	}
};

if (global.console) {
	if (global.flag[1410] == 0) {
		with (obj_border_controller) {
			_custom_show = true;
			hide_border();
		}
	}
}
