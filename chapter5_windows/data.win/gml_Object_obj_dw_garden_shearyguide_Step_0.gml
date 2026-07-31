if (!init) {
	init = 1;

	with (obj_item_knock_off_bar)
		on_knock_away = other.return_can_to_its_place;

	if (global.flag[1374]) {
		with (shearies[0])
			instance_destroy();

		with (shearies[1])
			instance_destroy();
	}

	if (instance_exists(obj_mainchara)) {
		if (!obj_mainchara.holding_item) {
			with (obj_wateringcan_pedestal) {
				if (helditem != -4) {
					if ((obj_mainchara.y > 560 && y < 560) || (obj_mainchara.y < 560 && y > 560)) {
						with (helditem)
							instance_destroy();

						helditem = -4;
						frozen = false;
					}
				}
			}
		}
	}
}

for (var i = 0; i < array_length(shearies); i++) {
	if (shearies[i] != -4) {
		with (shearies[i]) {
			if (sprite_index == spr_scissordancer) {
				dancetimer += 1;

				if (dancetimer >= 30 && dancetimer <= 72)
					image_index += 0.25;

				if (dancetimer >= 115 && dancetimer <= 157)
					image_index -= 0.25;

				if (dancetimer >= 166)
					dancetimer = 0;
			} else if (sprite_index == spr_scissordancer_spinning && sinertimer >= 0) {
				sinertimer += (1/15);
				var ii = floor(image_index);
				image_index += 0.5;
				x = xx + (sin(sinertimer) * 70);
				y = yy + (cos(sinertimer) * 20);
				scr_depth(id, -10);

				if ((floor(image_index) % 2) == 0 && (ii % 2) != 0) {
					repeat (1) {
						with (instance_create(lerp(x + random_range(-10, 10), xx, 0.5), y + random_range(30, 50), obj_marker)) {
							sprite_index = choose(spr_bush_leaf, spr_bush_leaf2, spr_bush_leaf3);
							depth = other.depth - 1;
							image_speed = 0.5;
							hspeed = random_range(-5, 5);
							vspeed = random_range(-5, -2);
							friction = 0.5;
							gravity = 0.5;
							scr_darksize();
							scr_lerpvar("image_alpha", 1, 0, 60);
							scr_doom(self, 60);
						}
					}
				}
			}
		}
	}
}

if (cutscenecon == 1 && !d_ex() && global.interact == 0) {
	cutscenecon = 4;
	global.interact = 1;

	with (obj_battlealphaer)
		battlealpha = 0;

	with (obj_battlealphaer)
		cur_alpha = 0;

	cutscene_master = scr_cutscene_make();
	var players_are_far_away = scr_trigcheck("far_away_from_scene");
	c_pannable(1);
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
	var startcamx = camerax();
	var startcamy = cameray();
	var walkspeed = 8;
	var camspeed = walkspeed;
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, camspeed);
	scr_maincharacters_actors();
	var lay = "Assets_Cutscene";
	var krisd = findspriteinfo(spr_krisu_dark, lay);
	var sud = findspriteinfo(spr_susieu_dark, lay);
	var rad = findspriteinfo(spr_ralseiu, lay);
	var camx = camerax();
	var camy = cameray();
	var camstart = {
		x: camx,
		y: camy
	};

	if (kr_actor.x < 1040) {
		c_sel(kr);
		c_facing("r");
		c_sel(ra);
		c_facing("r");
		c_sel(su);
		c_facing("r");
	} else if (kr_actor.x > 1360) {
		c_sel(kr);
		c_facing("l");
		c_sel(ra);
		c_facing("l");
		c_sel(su);
		c_facing("l");
	} else {
		c_sel(kr);
		c_facing("u");
		c_sel(ra);
		c_facing("u");
		c_sel(su);
		c_facing("u");
	}

	var krpos1 = krisd;
	var supos1 = sud;
	var rapos1 = rad;

	if (!players_are_far_away) {
		var krstart = {
			x: kr_actor.x,
			y: kr_actor.y
		};
		var rastart = {
			x: ra_actor.x,
			y: ra_actor.y
		};
		var sustart = {
			x: su_actor.x,
			y: su_actor.y
		};
		var walkwait = scr_returnwait_instance(krstart, krpos1, walkspeed);
		c_wait(10);
		c_pan(cam.x, cam.y, walkwait);
		c_wait(10);
		c_sel(kr);
		c_walkto(krpos1, walkwait, "u");
		c_sel(ra);
		c_walkto(rapos1, walkwait, "u");
		c_sel(su);
		c_walkto(supos1, walkwait, "u");
		c_wait(walkwait + 1);
	} else {
		var krtele = scr_heromarker("kr", "cutfar");
		var sutele = scr_heromarker("su", "cutfar");
		var ratele = scr_heromarker("ra", "cutfar");
		var krstart = {
			x: kr_actor.x,
			y: kr_actor.y
		};
		krpos1 = krisd;
		var walkwait = min(90, scr_returnwait_instance(krstart, krpos1, walkspeed * 2));
		c_pan(cam.x, cam.y, walkwait);
		c_wait(walkwait);
		c_wait(5);
		var walkwait2 = scr_returnwait_instance(krtele[2], krpos1, walkspeed);
		c_sel(kr);
		c_setxy(krtele[0], krtele[1]);
		c_walkto(krpos1, walkwait2, "u");
		c_sel(su);
		c_setxy(sutele[0], sutele[1]);
		c_walkto(supos1, walkwait2, "u");
		c_sel(ra);
		c_setxy(ratele[0], ratele[1]);
		c_walkto(rapos1, walkwait2, "u");
		c_wait(walkwait2 + 1);
	}

	c_wait(10);
	c_customfunc(function(arg0) {
		with (obj_trigger_interact)
			myinteract = 0;

		var _obj = arg0[0];
		var _sh = arg0[1];
		_obj.con = 100;
		snd_play(snd_lawnmower);
		_obj.timer = -20;

		with (obj_dw_garden_shearyguide)
			scr_lerpvar("cutting_bush", -0.15, 1, 175);

		for (var i = 0; i < 2; i++) {
			_sh[i].sprite_index = spr_scissordancer_idle;
			var offset = 46;
			_sh[i].x -= offset;
			_sh[i].image_index = 0;
			_sh[i].image_speed = 0;
			_sh[i].image_speed = 0;
			_sh[i].sinertimer = -1;

			if (_sh[i].image_xscale < 0)
				_sh[i].image_xscale = 2;

			with (_sh[i])
				scr_shakeobj();

			_sh[i].image_index = 0;

			with (_sh[i]) {
				scr_lerpvar("x", x, (xx + (160 * (i - 0.5))) - offset, 15, 1, "out");
				scr_lerpvar("y", y, yy, 15, 1, "out");

				with (instance_create(x + 14, y - 2, obj_marker_fancy)) {
					image_speed = 0.25;
					scr_darksize();
					owner = other.id;

					step_func = function() {
						x = owner.x + 14;
						y = owner.y - 2;
					};

					sprite_index = spr_vfx_angry;
					scr_doom(self, 156);
				}
			}
		}

		snd_play(snd_grab);
	}, [scissor_object, shearies]);
	c_wait(90);
	c_customfunc(function(arg0) {
		arg0[0][0].image_index = 2;
		arg0[0][1].image_index = 2;
	}, [shearies]);
	c_wait(60);
	c_customfunc(function(arg0) {
		var _kr = arg0[0];
		obj_mainchara.x = _kr.x;
		obj_mainchara.y = _kr.y;
	}, [kr_actor]);
	c_wait(5);
	c_customfunc(function(arg0) {
		var played_alert_sound = false;
		global.interact = 0;

		with (obj_mainchara)
			freeze = 1;

		global.flag[7] = 1;

		for (var i = 0; i < 2; i++) {
			var enemy = instance_create(arg0[i].x, arg0[i].y, obj_chaseenemy);

			if (played_alert_sound)
				enemy.noAlertSound = 1;

			played_alert_sound = true;
			enemy.radius = 999999;
			enemy.sprite_index = arg0[i].sprite_index;
			enemy.touchsprite = arg0[i].sprite_index;
			enemy.largetouchregion = 60;
			enemy.encounterflag = 0;
			enemy.myencounter = 205;
			enemy.ignoresolid = true;
			enemy.chasetype = 7;
			enemy.alertcon = 1;
			instance_destroy(arg0[i]);
		}

		with (obj_darkcontroller)
			charcon = 0;
	}, shearies);
	c_wait(25);
	c_customfunc(function() {
		with (obj_scissor_flower_chaser_scissor)
			bulletzone_active = false;

		global.specialbattle = 3;

		with (obj_dw_garden_shearyguide) {
			waitforbattle = 1;
			bush_arrangement.x = -1000;
		}
	}, []);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 4 && waitforbattle > 0) {
	if (i_ex(obj_battlecontroller)) {
		with (obj_chaseenemy)
			instance_destroy();

		with (obj_confetti_overworld)
			instance_destroy();
	}

	waitforbattle++;

	with (obj_solidblocksized_alt)
		instance_destroy();

	if (waitforbattle > 70 && !i_ex(obj_battlecontroller)) {
		waitforbattle = false;
		cutscenecon = 5;
		scr_debug_print("continue");
		scr_delay_var("cutscenecon", 6, 2);
		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		c_pannable(1);
		c_wait(10);
		c_panobj(1200, 15);
		c_wait(15);
		c_pannable(0);
		c_globalvar("facing", 3);
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	}
}

if (cutscenecon == 6 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	global.flag[7] = 0;
	cutscenecon = 7;
	scr_flag_set_ext(grass1flag, tutorialbit, 1);

	with (obj_mainchara) {
		drawbattlemode = 1;
		cutscene = 0;
		freeze = 0;
	}

	global.flag[1374] = 1;
	var newshear = instance_create_depth(camerax(), -100, 0, obj_scissor_flower_chaser_scissor, {
		has_bulletarea: true
	});
	newshear.startspeed = 6;
	newshear.flower_range = 20;
	newshear.despawn_when_stuck = true;
	newshear.has_bulletarea = true;
	global.facing = 4;

	with (obj_scissor_flower_chaser_scissor)
		bulletzone_active = 1;

	with (obj_scissor_flower_chaser_scissor) {
		con = 3;
		timer = 999;
		success = true;
		var gm = scr_genmarker("scissor2");

		if (instance_exists(gm)) {
			x = gm.x - 100;
			y = gm.y;
			xstart = gm.x + 20;
			ystart = gm.y + 20;
			target_x = xstart;
			target_y = ystart;
			startdirection = 0;
		}
	}
}

with (obj_scissor_flower_chaser_scissor) {
	if (scr_flag_get_ext(1365, 8) == 0 && place_meeting(x, y, other.flora_shrub_1)) {
		with (other.flora_shrub_1) {
			scr_lerpvar("image_index", 0, 4, 8);
			scr_doom(self, 8);
			snd_play(snd_wing);

			with (block)
				instance_destroy();

			scr_flag_set_ext(1365, 8, 1);
		}
	}

	if (scr_flag_get_ext(1365, 10) == 0 && place_meeting(x, y, other.flora_shrub_2)) {
		with (other.flora_shrub_2) {
			scr_lerpvar("image_index", 0, 4, 8);
			scr_doom(self, 8);
			snd_play(snd_wing);

			with (block)
				instance_destroy();

			scr_flag_set_ext(1365, 10, 1);
		}
	}
}

event_user(9);

if (tutorialcon == 0) {
	var _engaged = false;

	with (obj_wateringcan) {
		if (engaged) {
			other.watering_timer++;
			_engaged = true;
		}
	}

	if (!_engaged)
		watering_timer = 0;

	if (watering_timer >= 45) {
		tutorialcon = 1;
		scr_flag_set_ext(grass1flag, tutorialbit, 1);
	}

	if (scr_trigcheck("watering_hint") && !_engaged) {
		scr_flag_set_ext(grass1flag, tutorialbit, 1);
		tutorialcon = 2;
		global.interact = 1;
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\E8* (Kris^1, you can hold ~1 to water longer...!)/%", scr_get_input_name(4), "obj_dw_garden_shearyguide_slash_Step_0_gml_339_0");
		d_make();
	}
}

if (tutorialcon == 2) {
	with (obj_mainchara)
		alarm[1] = 0;
}

if (tutorialcon == 2 && !d_ex()) {
	global.interact = 0;
	tutorialcon = 1;
}
