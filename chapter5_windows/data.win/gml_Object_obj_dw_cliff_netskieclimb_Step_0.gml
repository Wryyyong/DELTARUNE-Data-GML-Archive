if (!init) {
	if (global.plot < 400) {
		with (obj_shortcut_door)
			instance_destroy();
	}

	for (var i = 0; i < 8; i++)
		player_movement_history[i] = [obj_mainchara.x, obj_mainchara.y];

	init = 1;

	with (obj_treasure_fox) {
		if (mode == 0) {
			with (instance_create(x, y, obj_dw_garden_secretfox)) {
				assign_target(other);
				canshowtail = false;
			}
		}
	}

	if (global.plot < 330)
		scr_delay_var("cutscenecon", 3, 100);

	if (scr_flag_get_ext(room_flag, FOX_STAIRS_FLAGBIT) == 1) {
		make_stairs();

		with (obj_treasure_fox) {
			if (mode == 2)
				instance_destroy();
		}
	}

	if (scr_flag_get_ext(room_flag, FOX_FLEE_FLAGBIT) == 1) {
		with (obj_treasure_fox) {
			if (mode == 1)
				con = 5;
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

if (foxcon == 0) {
	if (scr_trigcheck("stackbreak")) {
		var applied_speed = point_distance(0, 0, player_speedx_average, player_speedy_average);
		var applied_direction = point_direction(0, 0, player_speedx_average, player_speedy_average);

		with (obj_dw_garden_shroomstack) {
			var stacklength = array_length(stack);

			if (stacklength > 1) {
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
					shroom.destroy_on_overlap = true;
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
			if (!manual_check)
				appear();
		}

		foxcon = 0;
	}
}

if (!obj_mainchara.visible) {
	with (obj_dw_garden_shroomstack)
		disappear();
}

if (cutscenecon == 3.1 && scr_trigcheck("cut1")) {
	cutscenecon = 4;
	c_waitcustom_end();
}

if (cutscenecon == 3) {
	cutscenecon = 3.1;
	cutscene_master = scr_cutscene_make();
	actor_count = 2;
	var aqpos1 = findspriteinfo(spr_aqua_clapping, undefined);
	aq = actor_count + 1;
	aqua_actor = scr_actor_quick_setup(aqpos1, aq, "aqua");
	var sepos = findspriteinfo(spr_seth_idle, undefined);
	se = actor_count + 2;
	seth_actor = scr_actor_quick_setup(sepos, se, "seth");
	c_sel(se);
	c_var("image_xscale", -2);
	c_imagespeed(0.25);
	c_var("auto_walk", 0);
	c_var("auto_facing", 0);
	c_var("auto_depth", 0);
	c_sel(aq);
	c_imagespeed(0.5);
	c_var("auto_walk", 0);
	c_var("auto_facing", 0);
	c_var("auto_depth", 0);
	c_waitcustom();
	c_customfunc(function() {
		var target = findspriteinfo(spr_aqua_walk_down, "NPCs", c_lime);

		with (obj_dw_cliff_netskieclimb)
			aquajumptoplace(target, 16, 0, undefined, -16);
	});
	c_waitcustom();
	c_sel(se);
	c_sprite(spr_seth_walk_up);
	c_imagespeed(0);
	c_imageindex(0);
	c_sel(aq);
	c_imagespeed(0.25);
	c_sprite(spr_aqua_sleevewave);
	c_sel(se);
	c_wait(20);
	c_sprite(spr_seth_walk_up);
	c_imageindex(0);
	c_imagespeed(0.25);
	c_sel(aq);
	c_walk("u", 5, 20);
	c_sprite(spr_aqua_walk_up);
	c_wait(5);
	c_lerp_var_instance(aqua_actor, "image_alpha", 1, 0, 10);
	c_sel(se);
	c_sprite(spr_seth_walk_left);
	c_imagespeed(0.25);
	c_walk("r", 7, 60);
	c_wait(6);
	c_sprite(spr_seth_walk_up);
	c_walk("u", 5, 60);
	c_imagespeed(0.25);
	c_wait(25);
	c_lerp_var_instance(seth_actor, "image_alpha", 1, 0, 10);
	c_wait(60);
	c_terminatekillactors();
}

if (global.flag[20] == 1 && lastflag20 == 1)
	seth_actor.sprite_index = spr_seth_thonk;

if (global.flag[20] == 2 && lastflag20 == 2) {
	seth_actor.sprite_index = spr_seth_adjust_glasses;
	seth_actor.image_speed = 0;
}

lastflag20 = global.flag[20];
global.flag[20] = 0;

if (cutscenecon == 4 && !i_ex(obj_cutscene_master)) {
	global.plot = 330;
	cutscenecon = -1;
}

if (global.flag[1474] > 0 && !room_changed) {
	room_changed = true;

	with (obj_treasure_fox) {
		if (mode == 0)
			instance_destroy();
	}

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
				msgsetloc(0, "* (There's no room to take a bite...)/", "obj_dw_cliff_netskieclimb_slash_Step_0_gml_376_0");
				msgnextloc("* (Should have made a reservation.)/%", "obj_dw_cliff_netskieclimb_slash_Step_0_gml_377_0");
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

if (endcustom == true) {
	endcustom = false;
	c_waitcustom_end();
}

if (scr_trigcheck_ext("ledge_depth_high", 1198) || scr_trigcheck_ext("ledge_depth_high", 1164))
	layer_depth(ledge_layer, 900000);

if (scr_trigcheck_ext("ledge_depth_low", 1198) || scr_trigcheck_ext("ledge_depth_low", 1164))
	layer_depth(ledge_layer, 50100);

if (generate_scissors == -1 && i_ex(obj_climb_kris)) {
	if (obj_climb_kris.fallingcon == 0) {
		if (scr_trigcheck_ext("start_spawning_scissors", 1164)) {
			generate_scissors = 0;
			scissor_speed = 4.75;
			scissor_mode = 0;
		} else if (scr_trigcheck_ext("start_spawning_scissors_slow", 1164)) {
			generate_scissors = 0;
			scissor_speed = 4.5;
			scissor_mode = 0;
		} else if (scr_trigcheck_ext("easy_spawning_scissors", 1164)) {
			generate_scissors = 0;
			scissor_speed = 4;
			scissor_mode = 1;
		} else {
			with (obj_climb_vinecuttable) {
				if (con == -1) {
					con = 0;
					timer = 0;
				}
			}
		}
	}
} else if (generate_scissors >= 0) {
	var numcheck = [];

	if (scissor_mode == 1) {
		if ((generate_scissors % 140) == 0)
			numcheck = [5, 7, 9, 11];
		else if ((generate_scissors % 140) == 70)
			numcheck = [4, 6, 8, 10];
	} else if (scissor_speed >= 4.7) {
		if ((generate_scissors % 90) == 45)
			numcheck = [1, 3];
		else if ((generate_scissors % 90) == 0)
			numcheck = [2];
	} else if ((generate_scissors % 140) == 70) {
		numcheck = [12, 14];
	} else if ((generate_scissors % 140) == 0) {
		numcheck = [13];
	}

	for (var i = 0; i < array_length(numcheck); i++) {
		var gm = scr_genmarker("scissor_spawn_" + string(numcheck[i]));

		with (instance_create(gm.x, gm.y, obj_climb_scissors)) {
			if (numcheck[i] >= 12) {
				movedirection = -1;
				angle = 270;
			}

			movespeed = other.scissor_speed * movedirection;
			endtime = 150;
			visible = true;
			destroy_on_complete = false;
			never_reset = true;
			con = 2;
			vsp = -movespeed;
			timer = 0;
		}
	}

	generate_scissors++;

	if (scr_trigcheck_ext("stop_spawning_scissors", 1164)) {
		generate_scissors = -1;

		with (obj_climb_scissors) {
			if (!scr_onscreen(self))
				instance_destroy();
		}

		with (obj_climb_vinecuttable) {
			if (con == 1) {
				con = -1;
				timer = 0;
			}

			setxy(x + (room_width * 4), y, myclimb);
		}
	}
}
