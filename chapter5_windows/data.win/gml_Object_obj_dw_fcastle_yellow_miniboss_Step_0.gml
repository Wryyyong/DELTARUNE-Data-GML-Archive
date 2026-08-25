if (!init) {
	init = 1;
	var gm = scr_genmarker("bounce_left");

	with (gm) {
		var leaves = instance_create(x - 40, y, obj_slashpusher_anchor);
		leaves.index = 90;
		array_push(other.bounce_items, leaves);

		with (leaves)
			scr_darksize();

		var flower = instance_create(x, y - 200, obj_slashpusher);
		flower.index = leaves.index;
		flower.angle = 45;
		flower.strength = 10;
		flower.stem_ease_x = ease_inout_back;
		flower.stem_ease_y = ease_linear;
		flower.force_yplat = true;
		array_push(other.bounce_items, flower);
	}

	gm = scr_genmarker("bounce_right");

	with (gm) {
		var leaves = instance_create(x + 40, y, obj_slashpusher_anchor);
		leaves.index = 91;

		with (leaves)
			scr_darksize();

		array_push(other.bounce_items, leaves);
		var flower = instance_create(x, y - 120, obj_slashpusher);
		flower.index = leaves.index;
		flower.angle = 135;
		flower.strength = 10;
		flower.stem_ease_x = ease_inout_back;
		flower.stem_ease_y = ease_linear;
		flower.force_yplat = true;
		array_push(other.bounce_items, flower);
	}

	for (var i = 0; i < array_length(bounce_items); i++)
		bounce_items[i].visible = 0;

	if (!hasgun) {
		with (obj_plat_enm_yellow_miniboss)
			instance_destroy();
	}

	if (global.flag[1454] >= 10)
		make_bounceflowers();

	if (global.flag[1454] >= 70) {
		var flowerlist = [];

		with (obj_plat_blueflower) {
			var inserted = false;

			for (var i = 0; i < array_length(flowerlist); i++) {
				if (x < flowerlist[i].x) {
					inserted = true;
					array_insert(flowerlist, i, id);
					break;
				}
			}

			if (!inserted)
				array_push(flowerlist, id);
		}

		for (var i = 0; i < array_length(flowerlist); i++) {
			with (flowerlist[i]) {
				is_yellow = (i % 2) == 0;

				if (has_coin == 3) {
					sprite_index = spr_stomp_flower_blue_big;

					if (is_yellow)
						sprite_index = spr_stomp_flower_yellow_big;
				} else {
					sprite_index = spr_stomp_flower_blue;

					if (is_yellow)
						sprite_index = spr_stomp_flower_yellow;
				}

				has_coin = 0;
			}
		}
	}

	if (global.flag[1454] >= 10 && global.flag[1454] < 70) {
		with (obj_plat_blueflower)
			instance_destroy();

		bluestring = -4;
		bluestring = scr_makenpc_fromasset(findsprite(spr_fcastle_yellow_miniboss_bluestring, "NPCs"), true);
		bluestring.issolid = false;

		with (bluestring) {
			scr_platswap_init(self, true);
			x += 10;
			y += 10;
		}

		with (bluestring.marker) {
			daddy = other.bluestring;
			sprite_index = spr_yellow_evidence;
			image_speed = 0;
			image_index = 4;
			shine_alpha = 1;
			col = 16777215;
			animindex = 0;
			siner = 0;

			step_func = function() {
				if (!instance_exists(daddy)) {
					instance_destroy();
					exit;
				}

				siner++;
				var yel = 42751;
				yel = 65535;
				col = merge_color(c_white, yel, (sin(siner / 15) * 0.25) + 0.75);
				var targ = 1;

				if (daddy.myinteract > 0)
					targ = 0;

				shine_alpha = lerp(shine_alpha, ((sin(siner / 15) * 0.45) + 0.65) * targ, 0.25);

				if (variable_instance_exists(daddy.id, "floortex") && instance_exists(daddy.floortex))
					depth = daddy.floortex.depth - 1;
			};

			draw_func = function() {
				if (!instance_exists(daddy)) {
					instance_destroy();
					exit;
				}

				var ys = array_get(scr_platswap_yscale(), 1);
				y = daddy.y + (28 * array_get(scr_platswap_yscale(), 0));
				image_yscale = ys * 2;
				animindex += 0.16666666666666666;
				draw_self();

				if (ys >= 0.9)
					draw_sprite_ext(spr_shine_white, animindex, x, y + 4, 2, 2, 0, col, shine_alpha);
			};
		}

		if (scr_keyitemcheck(27))
			bluestring.x = room_width * 4;
	}
}

if (con == 0) {
	if (!i_ex(obj_plat_enm_yellow_miniboss)) {
		con = 1;
		timer = 0;
		global.flag[1454] = max(global.flag[1454], 9);

		if (!i_ex(obj_plat_barrier))
			con = 2;
	}
}

if (con == 2 && !i_ex(obj_cutscene_master)) {
	con = 3;
	scr_musicer("flower_castle.ogg", 1, undefined, 5, 30);
	global.interact = 0;
}

if (scr_trigcheck_ext("leftbounce", 912)) {
	with (obj_slashpusher) {
		if (index == 20)
			angle = 150;
	}
}

if (scr_trigcheck_ext("rightbounce", 912)) {
	with (obj_slashpusher) {
		if (index == 20)
			angle = 30;
	}
}

if (con == 1) {
	con = 1.1;
	scr_delay_var("con", 2, 30);
	snd_free(global.currentsong[0]);

	with (obj_dialoguer_plat)
		instance_destroy();

	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_customfunc(function() {
		snd_free_all();
	});
	c_wait(1);
	c_pannable(1);
	kr_actor.hspeed = 0;
	obj_plat_player.hspeed = 0;
	c_pan(kr_actor.x - 332, cameray(), 30);
	c_wait(45);
	c_customfunc(function(arg0) {
		with (obj_plat_player)
			x = arg0.x;
	}, kr_actor);
	c_plat_moveto(su_actor, 912, -80);
	c_plat_moveto(ra_actor, 912, 80);
	c_wait(10);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_sndplay(snd_swing);
	c_plat_animate(su_actor, 8100);
	c_plat_animate(ra_actor, 2417);
	c_plat_animate(kr_actor, 5488);
	c_wait(15);
	c_sndplay(snd_feather_get);
	c_plat_animate(su_actor, 6048);
	c_plat_animate(ra_actor, 7823);
	c_plat_animate(kr_actor, 6189);
	c_wait(45);
	c_speaker("no_name");

	if (pattern_ran_out) {
		var mergedstring = bullet_pattern_expired_string + "/%";
		c_msgset(0, mergedstring);
	} else {
		c_msgsetsubloc(0, "* BULLET PATTERN was defeated!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_miniboss_slash_Step_0_gml_195_0");
	}

	c_talk_wait();
	c_sndplay(snd_wing);
	c_customfunc(function(arg0) {
		scr_plat_barrier_disable();

		with (obj_plat_camera) {
			min_x = -1;
			max_x = -1;
		}
	});
	c_wait(15);
	c_plat_stop_animation(su_actor);
	c_plat_stop_animation(ra_actor);
	c_plat_stop_animation(kr_actor);
	c_plat_turn(kr_actor, "l");
	c_plat_turn(ra_actor, "l");
	c_plat_turn(su_actor, "l");
	c_wait(30);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

with (bluestring) {
	if (myinteract == 3) {
		if (!scr_keyitemcheck(27)) {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (It's some kind of blue string...)/", "obj_dw_fcastle_yellow_miniboss_slash_Step_0_gml_226_0");
			msgnextloc("* (BlueString was added to your EVIDENCE.)/%", "obj_dw_fcastle_yellow_miniboss_slash_Step_0_gml_227_0");
			d_make();
			myinteract = 999;
		}
	}

	if (myinteract == 999 && !d_ex()) {
		scr_keyitemget(27);
		snd_play(snd_item);
		myinteract = 0;
		global.interact = 0;

		with (marker)
			instance_destroy();

		instance_destroy();
	}
}

with (npc_kawkaw) {
	if (!init) {
		scr_plat_depthcast();
		init = true;
	}
}

if (kaw_con == 1) {
	kaw_con = 2;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	scr_get_plat_followers();
	c_plat_prepare_followers();
	c_wait(1);
	c_plat_moveto(kr_actor, "kawkawkris", -60);
	c_plat_moveto(su_actor, "kawkawkris", 0);
	c_plat_moveto(ra_actor, "kawkawkris", 60);
	c_wait(5);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_plat_turn(kr_actor, "l");
	c_plat_turn(su_actor, "l");
	c_plat_turn(ra_actor, "l");
	c_sel(kr);
	c_var_instance(npc_kawkaw, "visible", false);
	c_sprite(spr_kakaw_pet);
	c_addxy(-40, 0);
	c_snd_play(snd_bird_happy_1);
	c_sel(ra);
	c_sprite(spr_ralsei_smile_right);
	c_wait(60);
	c_customfunc(function(arg0) {
		var kaw = instance_create(arg0.x, arg0.y, obj_marker_fancy);

		with (kaw) {
			height_percent = 2;
			sprite_index = arg0.sprite_draw;
			image_xscale = -2;
			x += 40;
			y -= 14;
			image_yscale = 2;
			image_speed = 0.25;
			con = 1;
			snd_play(snd_bird_happy_2);

			step_func = function() {
				if (con == 1) {
					height_percent = max(height_percent - 0.12, 0);

					if (height_percent <= 0)
						instance_destroy();
				}
			};

			draw_func = function() {
				if (height_percent > 0) {
					var _final_percent = min(height_percent, 1);
					var _spr_trueheight = sprite_get_height(sprite_index);
					var _shakeamt = (height_percent < 1.5) ? irandom_range(-4, 4) : 0;
					draw_sprite_part_ext(sprite_index, image_index, 0, 0, sprite_width / image_xscale, _final_percent * _spr_trueheight, x + _shakeamt, y + ((1 - _final_percent) * sprite_height), image_xscale, image_yscale, image_blend, image_alpha);
				}

				if (height_percent < 1)
					scr_vfxsprite(choose(4029, 4027), random_range(bbox_left, bbox_right), bbox_bottom, depth - 5, 0.5, random(1), -1, 0.02);
			};
		}

		scr_plat_makecoins(kaw.x, kaw.y, 5, 60, 10, 8, 2);
	}, npc_kawkaw);
	c_sel(kr);
	c_addxy(40, 0);
	c_plat_stop_animation(kr_actor);
	c_plat_stop_animation(su_actor);
	c_plat_stop_animation(ra_actor);
	c_wait(1);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (kaw_con == 2 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	kaw_con = 3;
}
