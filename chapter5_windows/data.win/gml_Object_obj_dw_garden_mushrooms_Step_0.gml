if (!init) {
	if (global.flag[1842] == 1) {
		with (obj_pushable_block) {
			if (x < 600) {
				x += 80;
				solidblock.x += 80;
			}
		}
	}

	for (var i = 0; i < 8; i++)
		player_movement_history[i] = [obj_mainchara.x, obj_mainchara.y];

	npc_tail = scr_marker_fromasset(findsprite(spr_tree_fox_pink_tail, "NPCs"));
	npc_tail.image_blend = c_white;
	npc_tail.image_speed = 0;
	npc_tail.visible = 0;
	npc_tail.depth = npc_floradinn.marker.depth + 5;

	if (first_spikes_pressed) {
		with (obj_floorspike) {
			if (extflag == "spikes1") {
				with (collision)
					instance_destroy();

				instance_destroy();
			}
		}
	}

	with (obj_waterable_trigger) {
		if (extflag == "water_flora")
			on_water = other.water_floradinn;
	}

	init = 1;

	with (obj_pushable_block) {
		if (xstart > 600) {
			with (instance_create(x, y, obj_dw_garden_secretfox)) {
				assign_target(other.id);
				eatspeed = 0.1;
			}
		}
	}

	with (obj_treasure_room_altsolid) {
		with (instance_create(x, y, obj_dw_garden_secretfox)) {
			assign_target(other);
			manual_check = true;
			mushroom_detection_range = 350;
		}
	}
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

if (global.flag[20] == 1) {
	if (i_ex(obj_dialoguer)) {
		if (obj_dialoguer.active == 1 && i_ex(obj_dialoguer.writer)) {
			var _msgno = obj_dialoguer.writer.msgno;

			if (currentmsg != _msgno) {
				global.flag[20] = 0;
				currentmsg = _msgno;
			} else if (last_tail_message != _msgno) {
				last_tail_message = _msgno;

				with (npc_tail)
					scr_lerpvar("image_index", 0, 8, 24);
			}
		}
	} else {
		last_tail_message = -1;
		global.flag[20] = 0;
	}
}

if (instance_exists(obj_mainchara.holding_item) && obj_mainchara.holding_item.object_index == obj_wateringcan) {
	if (scr_trigcheck("stackbreak2")) {
		var applied_speed = point_distance(0, 0, player_speedx_average, player_speedy_average);
		var xdiff = clamp(x - xprevious, -6, 6);
		var xloc = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		var yloc = obj_mainchara.y - 10;
		var shroom = instance_create(xloc, yloc, obj_dw_garden_physicswateringcan);
		shroom.fakeheight = yloc - obj_mainchara.bbox_bottom;
		shroom.y = obj_mainchara.bbox_bottom;
		shroom.direction = 325;
		shroom.speed = random_range(6 + (applied_speed * 0.4), 6 + (applied_speed * 0.7));
		shroom.rotation_speed = random_range(-25, 25);

		with (obj_mainchara.holding_item)
			instance_destroy();

		obj_mainchara.holding_item = -4;

		with (instance_create(obj_mainchara.x + (0.5 * obj_mainchara.sprite_width), obj_mainchara.y - 20, obj_marker)) {
			sprite_index = spr_dogcar_hit;
			scr_darksize();
			scr_doom(self, 3);
			snd_play(snd_punchweak);
			snd_play(snd_fall);
		}
	}
}

if (foxcon == 0) {
	if (scr_trigcheck("stackbreak")) {
		var applied_speed = point_distance(0, 0, player_speedx_average, player_speedy_average);
		var applied_direction = point_direction(0, 0, player_speedx_average, player_speedy_average);

		with (obj_dw_garden_shroomstack) {
			var stacklength = array_length(stack);

			if (stacklength > 1) {
				other.released_foxes = true;

				with (instance_create(obj_mainchara.x + (0.5 * obj_mainchara.sprite_width), obj_mainchara.y - 20, obj_marker)) {
					sprite_index = spr_dogcar_hit;
					scr_darksize();
					scr_doom(self, 3);
					snd_play(snd_punchweak);
					snd_play(snd_fall);
				}

				other.foxcon = 1;
				other.foxtimer = 0;
				var order = [];

				for (var i = 0; i < stacklength; i++)
					array_push(order, i);

				for (var i = 1; i < stacklength; i++) {
					var throwidx = irandom(array_length(order) - 1);
					var throworder = order[throwidx];
					array_delete(order, throwidx, 1);
					var xdiff = clamp(x - xprevious, -6, 6);
					var ydiff = clamp((y - yprevious) / 2, -6, 6);
					stacksize = 14;
					xdist[i] = lerp(xdist[i], xdiff * (0.5 * i), 0.15);
					ydist[i] = lerp(ydist[i], ydiff * (0.5 * i), 0.15);
					var xloc = x - (sprite_get_width(stack[i]) / 2) - xdist[i];
					var yloc = (y - sprite_get_height(stack[i]) - (i * stacksize) - ydist[i]) + abs(xdist[i] / 5);
					var s = stack[i];
					var shroom = instance_create(xloc, yloc, obj_dw_garden_physicsshroom);
					shroom.fakeheight = yloc - obj_mainchara.bbox_bottom;
					shroom.y = obj_mainchara.bbox_bottom;
					shroom.direction = (lerp(applied_direction, 90, 0.5) + 30) - ((60 * throworder) / (stacklength - 1));
					shroom.speed = random_range(4 + (applied_speed * 0.7), 4 + (applied_speed * 1));
					shroom.rotation_speed = random_range(-25, 25);
				}

				stack = [stack[0]];
				break;
			}
		}
	}
}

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
		with (obj_dw_garden_secretfox) {
			if (!manual_check && con == 0)
				appear();
		}

		foxcon = 0;
	}
}

if (!puzzle_solved && global.flag[1362] && global.interact == 0 && !d_ex()) {
	global.interact = 1;

	with (obj_darkcontroller)
		charcon = 0;

	global.menuno = 0;
	global.submenu = 0;
	netskiecon = 1;
	snd_play(snd_noise);

	with (npc_floradinn) {
		face0allowed = false;
		face1allowed = false;
		face2allowed = false;
		face3allowed = false;
	}

	global.facing = 3;

	with (npc_floradinn) {
		with (instance_create(x - 40, y - 100, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
	}

	puzzle_solved = 1;
	scr_delay_var("netskiecon", 2, 6);
}

if (netskiecon == 2) {
	netskiecon = 2.1;
	npc_floradinn.y -= 20;
	npc_floradinn.marker.sprite_index = spr_tree_fox_idle;
	npc_tail.visible = 0;
	npc_floradinn.marker.image_speed = 0;
	scr_delay_var("netskiecon", 3, 30);
}

if (netskiecon == 3) {
	global.interact = 0;
	npc_floradinn.face0allowed = 0;
	npc_floradinn.face1allowed = 0;
	npc_floradinn.face2allowed = 0;
	npc_floradinn.face3allowed = 0;
	npc_floradinn.marker.sprite_index = spr_tree_fox_laugh;
	netskiecon = 4;
	npc_floradinn.marker.image_speed = 0.25;
	snd_play(snd_creepylaugh);

	with (npc_floradinn.marker)
		scr_lerpvar("image_alpha", 1, 0, 30);

	scr_doom(npc_floradinn, 30);
	scr_doom(npc_floradinn.marker, 30);
}

if (cutscenecon == 1 && !d_ex()) {
	if (global.flag[1319] == 1) {
		global.interact = 1;
		cutscenecon = 2;
		cutscene_master = scr_cutscene_make();
		scr_maincharacters_actors();
		fl_pos = findspriteinfo(spr_flowery_shrug_spin, "NPCs");
		fl = actor_count + 1;
		fl_actor = instance_create(fl_pos.x, fl_pos.y, obj_actor);
		scr_actor_setup(fl, fl_actor, "flowery_jacket");
		fl_actor.sprite_index = fl_pos.sprite_index;
		as_pos = findspriteinfo(spr_asgore_walk_right_dw, "DEBUG_ASSETS");
		asg = actor_count + 2;
		as_actor = instance_create(as_pos.x, as_pos.y, obj_actor);
		scr_actor_setup(asg, as_actor, "asgoredw");
		as_actor.sprite_index = as_pos.sprite_index;
		yellow_marker = scr_dark_marker_fancy(marker_theater.x + (marker_theater.sprite_width / 2), marker_theater.bbox_bottom, spr_yellow_cool_right);
		yellow_marker.x -= 35;

		with (yellow_marker) {
			marker_theater = other.marker_theater;
			depth = marker_theater.depth + 10;
		}

		yellow_marker.draw_func = method(yellow_marker.id, cutoffdraw);
		c_wait(2);
		c_waittalk();
		c_sel_walkdirect(asg, 150, as_pos.y, 50);
		c_sel_walkdirect(fl, 230, fl_pos.y, 50);
		c_pannable(1);
		c_pan(0, 0, 30);
		c_wait(50);
		c_msgside("bottom");
		c_speaker("flowery");
		c_msgsetloc(0, "\\E0\\VT* Hey Goregore.../", "obj_dw_garden_mushrooms_slash_Step_0_gml_322_0");
		c_msgnextloc("\\E0\\Vk* Didn't you always wanna see a Cowboy show in realife?/", "obj_dw_garden_mushrooms_slash_Step_0_gml_323_0");
		c_msgcmd("sprite", 8233);
		c_facenext("asgore", "2");
		c_msgnextloc("\\E2* I suppose^1, it was a dream of mine^1, once.../", "obj_dw_garden_mushrooms_slash_Step_0_gml_326_0");
		c_sel_spritenext(asg, 5673);
		c_sel_spritenext(fl, 6139);
		c_facenext("flowery", "0");
		c_msgnextloc("\\E0\\V5* Heh^1, well.../", "obj_dw_garden_mushrooms_slash_Step_0_gml_330_0");
		c_msgnextloc("\\E2\\VC* He's showing right now./%", "obj_dw_garden_mushrooms_slash_Step_0_gml_331_0");
		c_msgcmd("sprite", 3688);
		c_talk_wait();
		c_var_lerp_instance(marker_curtain, "x", marker_curtain.xstart, marker_curtain.xstart - 160, 40, 2, "out");
		c_wait(50);
		c_var_lerp_instance(yellow_marker, "y", marker_theater.bbox_bottom, marker_theater.bbox_top + 84, 50, 2, "out");
		c_wait(50);
		c_sel_sprite(asg, 1686);
		c_autowalk(false);
		c_image_speed(0.25);
		c_speaker("asgore");
		c_msgsetloc(0, "\\Ed* Wowzers^1! Is he real!?/", "obj_dw_garden_mushrooms_slash_Step_0_gml_346_0");
		c_facenext("flowery", "2");
		c_msgnextloc("\\E2\\Vt* Mostlys./%", "obj_dw_garden_mushrooms_slash_Step_0_gml_348_0");
		c_talk_wait();
		c_panobj(1200, 30);
		c_wait(30);
		c_pannable(0);
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	} else {
		global.interact = 1;
		cutscenecon = 2;
		cutscene_master = scr_cutscene_make();
		scr_maincharacters_actors();
		fl_pos = findspriteinfo(spr_flowery_shrug_spin, "NPCs");
		fl = actor_count + 1;
		fl_actor = instance_create(230, fl_pos.y, obj_actor);
		scr_actor_setup(fl, fl_actor, "flowery_jacket");
		fl_actor.sprite_index = spr_flowery_walk_downright_jacket;
		as_pos = findspriteinfo(spr_asgore_walk_right_dw, "DEBUG_ASSETS");
		asg = actor_count + 2;
		as_actor = instance_create(150, as_pos.y, obj_actor);
		scr_actor_setup(asg, as_actor, "asgoredw");
		as_actor.sprite_index = as_pos.sprite_index;
		yellow_marker = scr_dark_marker_fancy(marker_theater.x + (marker_theater.sprite_width / 2), marker_theater.bbox_top + 84, spr_yellow_cool_right);
		yellow_marker.x -= 35;

		with (yellow_marker) {
			marker_theater = other.marker_theater;
			depth = marker_theater.depth + 10;
		}

		yellow_marker.draw_func = method(yellow_marker.id, cutoffdraw);
		marker_curtain.x = marker_curtain.xstart - 160;
		c_sel_sprite(asg, 1686);
		c_autowalk(false);
		c_image_speed(0.25);
		c_wait(5);
		c_waittalk();
		c_pannable(1);
		c_pan(0, 0, 15);
		c_wait(15);
		c_msgside("bottom");
		c_speaker("asgore");
		c_msgsetloc(0, "\\E4* If only I could have shown something like this to Kris./", "obj_dw_garden_mushrooms_slash_Step_0_gml_405_0");
		c_msgnextloc("\\E5* They would always do finger guns^1, and pretend to shoot me.../", "obj_dw_garden_mushrooms_slash_Step_0_gml_406_0");
		c_facenext("flowery", "2");
		c_msgnextloc("\\E2\\Vu* Heh^1, shooting out fingers at your dad^1? That's so human./%", "obj_dw_garden_mushrooms_slash_Step_0_gml_408_0");
		c_talk_wait();
		c_panobj(1200, 30);
		c_wait(30);
		c_pannable(0);
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	}
}

if (cutscenecon == 2) {
	global.interact = 1;

	if (!i_ex(cutscene_master)) {
		scr_flag_set(7, 0);

		with (yellow_marker)
			instance_destroy();

		global.interact = 0;
		global.facing = 0;
		cutscenecon = 0;
	}
}

if (!first_spikes_pressed && global.flag[1842] == 1) {
	first_spikes_pressed = 1;
	snd_stop(snd_wing);
	snd_play(snd_wing);

	with (obj_floorspike) {
		if (extflag == "spikes1") {
			with (instance_create(x - 60, y - 100, obj_animation)) {
				sprite_index = spr_poof;
				image_xscale = 2;
				image_yscale = 2;
				image_speed = 0.5;
			}

			with (collision)
				instance_destroy();

			scr_doom(self, 4);
		}
	}
}

with (npc_floradinn) {
	with (marker)
		other.depth = depth;
}
