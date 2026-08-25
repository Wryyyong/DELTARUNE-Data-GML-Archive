if (!init) {
	for (var i = 0; i < 8; i++)
		player_movement_history[i] = [obj_mainchara.x, obj_mainchara.y];

	init = 1;

	with (obj_treasure_fox) {
		with (instance_create(x, y, obj_dw_garden_secretfox)) {
			assign_target(other);
			canshowtail = false;
		}
	}

	if (room != room_dw_fcastle_heldmushrooms) {
		with (obj_floorspike) {
			with (instance_create(x, y, obj_dw_garden_secretfox))
				assign_target(other);
		}
	}

	if (room != room_dw_fcastle_heldmushrooms) {
		with (obj_treasure_room) {
			with (instance_create(x, y, obj_dw_garden_secretfox)) {
				assign_target(other);
				canshowtail = false;
				manual_check = true;
			}
		}
	}

	with (obj_item_knock_off_bar) {
		instance_create(x, y, obj_dw_garden_secretfox).assign_target(self);
		on_knock_away = other.return_can_to_its_place;
	}
}

with (obj_item_knock_off_bar) {
	with (obj_dw_garden_shroomstack)
		other.can_knock_off = array_length(stack) > 1;
}

player_speedx_average = 0;
player_speedy_average = 0;

for (var i = 7; i > 0; i--) {
	player_speedx_average += (player_movement_history[i - 1][0] - player_movement_history[i][0]);
	player_speedy_average += (player_movement_history[i - 1][1] - player_movement_history[i][1]);
	array_set(player_movement_history, i, player_movement_history[i - 1]);
}

player_speedx_average += (obj_mainchara.x - player_movement_history[0][0]);
player_speedy_average += (obj_mainchara.y - player_movement_history[0][1]);
array_set(player_movement_history, 0, [obj_mainchara.x, obj_mainchara.y]);
player_speedx_average /= 8;
player_speedy_average /= 8;

with (obj_dw_garden_physicsshroom) {
	if (state == 1 && image_xscale >= 1 && place_meeting(x, y, obj_mainchara)) {
		hspeed = other.player_speedx_average * 1.1;
		vspeed = other.player_speedy_average * 1.1;
		fakeyspeed = -2;
		fakeheight = 0;
		state = 0;
	}
}

if (foxcon == 1) {
	foxtimer++;

	if (foxtimer == 20) {
		var totalfoxes = 0;
		fox_queue = [];

		with (obj_depthsorter) {
			if (layername == "DEPTHSORT_FOXES") {
				for (var ii = 0; ii < array_length(created_layers); ii++) {
					var lay = created_layers[ii];
					var _elements = layer_get_all_elements(lay);

					for (var i = 0; i < array_length(_elements); i++) {
						if (layer_get_element_type(_elements[i]) == 4) {
							var _x = layer_sprite_get_x(_elements[i]);
							var _y = layer_sprite_get_y(_elements[i]);
							var sf = instance_create(_x, _y, obj_dw_garden_secretfox);
							sf.fromasset = _elements[i];
							sf.x += 20;
							sf.y += 20;
							totalfoxes++;
							array_push(other.fox_queue, sf);
						}
					}
				}
			}
		}

		with (obj_dw_garden_secretfox) {
			if (!manual_check) {
				array_push(other.fox_queue, self);
				totalfoxes++;
			}
		}

		with (obj_genmarker) {
			if (totalfoxes > 145)
				break;

			var lay = layer_get_id(extflag);

			if (layer_exists(lay)) {
				var tm = layer_tilemap_get_id(lay);
				var tileinfo = tilemap_get_at_pixel(tm, x, y);
				var idx = tile_get_index(tileinfo);
				var sf = instance_create(x, y, obj_dw_garden_secretfox);
				sf.block = instance_create(x, y, obj_solidblocksized);
				sf.fromtile = idx;
				sf.tile_layer = tm;
				totalfoxes++;
				sf.x += 20;
				sf.y += 20;
				array_push(other.fox_queue, sf);
			}
		}

		fox_queue = scr_array_shuffle(fox_queue);
		alarm[11] = 1;
		foxcon = 0;
	}
}

if (!obj_mainchara.visible) {
	with (obj_dw_garden_shroomstack)
		disappear();
}

if (cutscenecon == 0 && global.interact == 0) {
	if (scr_trigcheck("cut1"))
		cutscenecon = 1;
}

if (cutscenecon == 1 && global.interact == 0) {
	cutscenecon = 2;
	alarm[0] = 1;
	global.interact = 1;
	global.facing = 0;
}

if (cutscenecon == 3) {
	cutscenecon = 4;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var aqpos1 = findspriteinfo(spr_aqua_clapping, undefined);
	aq = actor_count + 1;
	aqua_actor = scr_actor_quick_setup(aqpos1, aq, "aqua");
	var sepos = findspriteinfo(spr_seth_idle, undefined);
	se = actor_count + 2;
	seth_actor = scr_actor_quick_setup(sepos, se, "seth");
	c_pannable(1);
	c_sel(kr);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	var campos1 = scr_heromarker("gen", "cut1");
	c_pan(campos1[0], campos1[1], 30);
	c_msgside("bottom");
	c_wait(30);
	c_sel(aq);
	c_walk("u", 5, 180);
	c_sel(se);
	c_walk("u", 5, 180);
	c_panobj(kr_actor, 30);
	c_wait(30);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_pannable(0);
	c_terminatekillactors();
}

if (cutscenecon == 4 && !i_ex(obj_cutscene_maker)) {
	global.plot = 332;
	cutscenecon = -1;
	global.interact = 0;
}

if (global.flag[1474] > 0 && !room_changed) {
	scr_debug_print(string(global.flag[1474]));
	room_changed = true;

	with (obj_treasure_fox)
		instance_destroy();

	with (obj_dw_garden_secretfox)
		instance_destroy();

	with (obj_mainchara)
		holding_item = -4;

	with (obj_dw_garden_physicsshroom)
		instance_destroy();

	var flag = global.flag[1474];

	if (flag == 2) {
		var foxes = [findsprite(spr_dw_garden_fox_eat, "NPCs", c_yellow), findsprite(spr_dw_garden_fox_eat, "NPCs", c_fuchsia), findsprite(spr_dw_garden_fox_eat, "NPCs", c_lime), findsprite(spr_dw_garden_fox_eat, "NPCs", c_red), findsprite(spr_dw_garden_fox_eat, "NPCs", c_blue)];

		for (var i = 0; i < array_length(foxes); i++) {
			var fox = scr_makenpc_fromasset(foxes[i]);
			fox.issolid = true;
			fox.marker.image_blend = c_white;
			fox.marker.image_speed = random_range(0.2, 0.3);
			scr_setnpclogic(fox, {
				alwaysanimate: true
			}, function(arg0) {
				scr_speaker("no_name");
			});
		}
	} else if (i_ex(mushnpc)) {
		with (mushnpc) {
			with (marker)
				instance_destroy();

			instance_destroy();
		}
	}
}
