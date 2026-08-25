if (!init) {
	init = 1;
	scr_miniface_init_flowers();

	with (npc_aqua_start) {
		entity_gravity = 0;
		gravity = 0;
		con = 0;
		air_decel = 1;
		wallcollision = 0;
		physics = 0;
		loop = true;
		ground_decel = 1;
		force_animation(3477);
		timer = 0;
		custom_behaviour(function() {
			if (!global.pause_plat) {
				if (con == 0) {
					if (scr_trigcheck_ext("aqua_start", 910))
						con = 1;
				}

				if (con > 0) {
					timer++;

					if (timer <= 10)
						hspeed = lerp(hspeed, obj_plat_player.dashspeed * 2, timer / 10);

					if (timer >= 85) {
						if (timer == 85) {
							snd_play(snd_pirouette);
							force_animation(4552);
						}

						if (timer < 105) {
							image_xscale = 2 * -cos(degtorad((720 * (timer - 85)) / 20));
						} else if (timer == 105) {
							force_animation(3477);
							image_xscale = 2;
						}

						hspeed += 0.5;
						image_speed += 0.02;
						vspeed -= 0.1;
					}

					if (timer == 25) {
						scr_speaker("aqua");
						msgsetsubloc(0, "~1* Uuu^1, want to play fast game!?", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_ultradash_slash_Step_0_gml_55_0");
						d_make_plat(0, 1);
					}

					if (timer == 130) {
						with (obj_plat_loopboundary) {
							if (extflag == "aqua_x")
								instance_destroy();
						}
					}
				}
			}
		});
	}

	if (room_cleared) {
		with (npc_aqua_start)
			instance_destroy();

		with (npc_aqua)
			instance_destroy();

		with (npc_seth)
			instance_destroy();

		with (obj_plat_dash_aqua)
			instance_destroy();

		with (obj_plat_loopboundary)
			instance_destroy();

		shicon = -1;

		for (var i = 0; i < array_length(shis); i++)
			instance_destroy(shis[i]);
	}
}

if (scr_trigcheck_ext("disable_control", 910)) {
	if (obj_plat_player.dashing)
		obj_plat_player.can_jump = false;
}

if (shicon == 0 && !global.pause_plat && scr_trigcheck_ext("shi", 910)) {
	shicon = 1;
	snd_play(snd_tensionhorn);
	global.interact = 1;

	with (obj_plat_player) {
		gravity = 0;
		cutscene = 1;
		entity_gravity = 0;
		hspeed = 0;
		vspeed = 0;
		dashing = false;
		image_speed = 0;
		paused_imgspd = 0;
		snd_stop(windloop_sound);
	}

	with (obj_plat_follower) {
		state = 1;
		caterpillarmode = 0;
		gravity = 0;
		cutscene = 1;
		entity_gravity = 0;
		hspeed = 0;
		image_speed = 0;
		vspeed = 0;
	}

	with (obj_plat_dashlines)
		instance_destroy();
}

if (shicon == 1) {
	with (obj_plat_player) {
		image_speed = 0;
		paused_imgspd = 0;
	}

	shitimer++;

	if (shitimer == 10) {
		snd_play(snd_tensionhorn, 1, 1.1);

		with (obj_darkcontroller)
			charcon = 0;
	}

	if (shitimer == 30) {
		seth_bubble = scr_messagebubble(stringsetloc("Great job,#Aqua!", "obj_dw_fcastle_ultradash_slash_Step_0_gml_131_0"), npc_seth.x + 20, npc_seth.y - 120, npc_seth, 50);
		seth_bubble.tx = npc_seth.x;
		seth_bubble.ty = npc_seth.y - 60;
		seth_bubble.dropColor = merge_color(c_purple, c_black, 0.25);
		seth_bubble.textbubbleColor = merge_color(c_purple, c_white, 0.75);
	}

	if (shitimer == 80) {
		shicon = 2;
		global.interact = 0;

		with (obj_plat_game)
			paused = true;

		if (!instance_exists(obj_mainchara)) {
			with (obj_plat_player) {
				var mc = instance_create(x, y, obj_mainchara);
				mc.sprite_index = sprite_index;
				mc.image_index = image_index;
				mc.image_speed = 0;
				mc.cutscene = 1;
				mc.fun = 1;
				mc.depth = depth;
			}
		}

		with (obj_plat_player)
			instance_destroy();

		with (obj_plat_follower) {
			restore_default_behavior();

			with (back_marker)
				scr_doom(self, 30).respects_platmode = false;

			var cp = instance_create(x, y, obj_caterpillarchara);

			with (cp) {
				depth = other.depth;
				name = other.name;
				initialize();
				x = other.x;
				y = other.y;
				sprite_index = other.sprite_index;
				image_index = other.image_index;
				image_speed = 0;
				fun = 1;
				follow = 0;
				var after_sprite = sprite_index;

				if (name == "ralsei") {
					after_sprite = 4372;
					parent = obj_mainchara;
					var target = 24;
					global.cinstance[1] = id;
				} else {
					after_sprite = 8043;
					parent = obj_mainchara;
					global.cinstance[0] = id;
				}

				image_xscale = other.image_xscale;
				encounter_return_offset = [after_sprite, sprite_xoffset, sprite_yoffset, 2];
			}

			instance_destroy();
		}

		scr_battle(233, 0, shis[2], shis[1], shis[0]);

		with (npc_seth) {
			scr_lerpvar("x", x, camerax() + 515, 20).respect_plat_pause = false;
			scr_lerpvar("y", y, cameray() + 76, 20).respect_plat_pause = false;
			scr_doom(self, 25).respects_platmode = false;
		}

		with (npc_aqua) {
			scr_lerpvar("x", x, x + 140, 20).respect_plat_pause = false;
			scr_doom(self, 25).respects_platmode = false;
		}

		shicon = 2;
	}
}

if (shicon == 2) {
	if (encounterstate == 0 && i_ex(obj_battlecontroller)) {
		encounterstate = 1;
	} else if (encounterstate == 1 && i_ex(obj_battlecontroller) && obj_battlecontroller.bp <= 0) {
		encounterstate = 2;
		global.plot = max(global.plot, 465);
		var target = 1198;

		with (target)
			cutscene = 1;

		var close = -4;
		var closedist = 9999999999;

		with (obj_plat_movemarker) {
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
			cutscene = 0;
			dashing = 0;
			entity_gravity = 1.25;

			if (!global.pause_plat)
				gravity = 1.25;
		}

		camlerp = 10;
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

		camerax_set(target.x - 320);
		cameray_set(880);
	}

	if (camlerp >= 0 && instance_exists(obj_plat_player)) {
		camlerp--;
		cameray_set(880);

		with (obj_plat_camera)
			x = lerp(x, obj_plat_player.x, 0.1 * (10 - other.camlerp));

		if (camlerp == 0) {
			shicon = 3;

			with (obj_plat_player) {
				entity_gravity = 1.25;

				if (!global.pause_plat)
					gravity = 1.25;
			}
		}
	}
}

var manager = id;

with (npc_starwalker) {
	if (array_get(scr_platswap_yscale(), 0) < 0.5) {
		marker.visible = true;

		if (myinteract == 3) {
			global.interact = 1;
			myinteract = 999;
			talked++;
			scr_speaker("no_name");
			msgsetloc(0, "* It was a long journey but now it is time/%", "obj_dw_fcastle_ultradash_slash_Step_0_gml_344_0");

			if (talked > 1)
				msgsetloc(0, "* The final\n                     \\cYStarwalker\\cW/%", "obj_dw_fcastle_ultradash_slash_Step_0_gml_348_0");
			else
				myinteract = 4;

			d_make();
		} else if (myinteract == 4 && !d_ex()) {
			timer++;

			if (timer == 1) {
				with (marker)
					scr_oflash().flashspeed = 0.125;

				var snd = snd_play(snd_boost, 1, 0.2);
				snd_pitch_time(snd, 0.8, 30);
			}

			if (timer == 40) {
				snd_stop(snd_chargeshot_charge);

				with (marker) {
					scr_flag_set_ext(manager.PROGRESS_FLAG, manager._SEEN_STARWALKER_BIT, 1);
					sprite_index = spr_npc_originalstarwalker_final;
					snd_play(snd_sparkle_glock);
				}
			}

			if (timer == 90)
				myinteract = 3;
		}

		if (myinteract == 999 && !d_ex()) {
			myinteract = 0;
			global.interact = 0;
		}
	} else {
		marker.visible = false;
	}
}

if (has_floradinn && instance_exists(obj_platswap_prop)) {
	has_floradinn = false;

	with (obj_floradinn_overworld) {
		scr_lerpvar("image_alpha", 1, 0, 5);
		scr_doom(self, 5);
	}
}

with (obj_plat_player) {
	if (fallen_in_pit) {
		with (obj_plat_bulletred)
			instance_destroy();
	}
}
