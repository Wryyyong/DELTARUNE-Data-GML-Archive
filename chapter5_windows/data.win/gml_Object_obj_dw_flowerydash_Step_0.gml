if (!init) {
	init = 1;
	skipintro = false;
}

if (con == 0) {
	if (skipintro) {
		con = 1;
	} else {
		scr_fadein(30);
		con = 1;
		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		scr_maincharacters_actors();
		fl = actor_count + 1;
		fl_actor = instance_create(630, 389, obj_actor);
		scr_actor_setup(fl, fl_actor, "flowery");
		fl_actor.sprite_index = spr_flowery_pose_point_cooler;
		fl_actor.sway = 0;
		fl_actor.auto_depth = false;
		fl_actor.auto_walk = false;
		fl_actor.depth = 2000000;
		var floweryX = 480;
		var floweryY = 117;
		c_msgside("bottom");
		c_sel(kr);
		c_sprite(spr_kris_dw_landed);
		c_imagespeed(0);
		c_visible(0);
		c_customfunc(function(arg0) {
			with (instance_create(arg0.x + 20, arg0.y, obj_marker_fancy)) {
				sprite_index = spr_kris_dw_plummet;
				image_speed = 1;
				image_yscale = -2;
				image_xscale = 2;
				vspeed = -12;
				y += 520;
				depth = 50000;
				state = 0;

				step_func = function() {
					if (state == 0) {
						if (y < 300) {
							snd_play(snd_wing);
							x -= 20;
							gravity = 0.8;
							y += 30;
							sprite_index = spr_kris_jump_ball_fixed;
							state = 1;
						}
					} else if (y >= 320) {
						snd_play(snd_noise);
						c_waitcustom_end();
						instance_destroy();
					}
				};
			}
		}, kr_actor);
		c_waitcustom();
		c_visible(true);
		c_wait(11);
		c_sel(fl);
		c_sprite(spr_flowery_idle3_sweat);
		c_imagespeed(0.25);
		c_customfunc(function(arg0) {
			with (obj_parallax_cliffs)
				scr_lerpvar("suny", suny, 0.3, 60, 2, "inout");

			with (arg0[0]) {
				auto_depth = false;
				scr_lerpvar("x", x, arg0[1], 60, -1, "out");
				scr_lerpvar("y", y, arg0[2], 55, 3, "out");
			}
		}, [fl_actor, floweryX, floweryY]);
		c_wait(31);
		c_sel(fl);
		c_var("depth", 50000);
		c_var("sway", floweryY);
		c_setxy(floweryX, floweryY);
		c_speaker("flowery_s");
		c_msgsetloc(0, "\\EF* Heheh..^1. you..^1. almost got past me for a second there!/", "obj_dw_flowerydash_slash_Step_0_gml_92_0");
		c_msgnextloc("\\EE* But wake up^1, Kris^1! I can NEVER lose to you.../", "obj_dw_flowerydash_slash_Step_0_gml_93_0");
		c_msgnextloc("\\EF* ..^1. because I'm not alone!/%", "obj_dw_flowerydash_slash_Step_0_gml_94_0");
		c_talk_wait();
		c_customfunc(function() {
			for (var i = 1; i <= 6; i++)
				scr_script_delayed(create_flower, i * 10, i - 1);
		});
		c_lerpvar_instance(id, "flower_accel", 0, 5, 60, 2, "inout");
		c_lerpvar_instance(id, "flower_radius", flower_radius, 90, 90, 2, "inout");
		c_wait(30);
		c_sprite(spr_flowery_poweringup);
		c_imagespeed(0);
		c_imageindex(0);
		c_var_instance(id, "floweryanim", 1);
		c_customfunc(function(arg0) {
			snd_play(snd_wing);

			with (instance_create(arg0.x + 20, arg0.y + 40, obj_marker)) {
				sprite_index = spr_flowery_jacket_flutter;
				image_speed = 0.25;
				scr_darksize();
				scr_lerpvar("image_alpha", 1, 0, 60);
				scr_doom(self, 60);
				hspeed = 3;
				vspeed = -2;
			}
		}, fl_actor);
		c_wait(50);
		c_lerpvar_instance(id, "flower_accel", 5, 3, 60, 2, "inout");
		c_speaker("flowery_s");
		c_msgsetloc(0, "\\EG* Watch and learn^1, Kris..^1. the TRUE power of friendship!/%", "obj_dw_flowerydash_slash_Step_0_gml_130_0");
		c_talk_wait();
		c_customfunc(snd_play_flowery, 166);
		c_lerpvar_instance(id, "flower_accel", 3, 10, 60, 2, "in");
		c_lerpvar_instance(id, "flower_radius", 90, 0, 60, 2, "in");
		c_var_instance(id, "floweryanim", 0);
		c_lerpvar_instance(fl_actor.id, "image_index", 0, 4, 20);
		c_customfunc(function() {
			with (obj_parallax_cliffs)
				scr_lerpvar("suny", suny, 1, 60, 2, "inout");

			overlay = instance_create(0, 0, obj_marker);

			with (overlay) {
				sprite_index = spr_pxwhite;
				image_xscale = 640;
				image_yscale = 480;
				image_alpha = 0;
				scr_lerpvar("image_alpha", 0, 1, 45);
			}

			with (obj_border_controller)
				add_overlay_layer(16777215, 0, 1, 45);
		});
		c_wait(60);
		c_customfunc(function() {
			kr_sprite = spr_kris_kneel_start;
			scr_lerpvar("kr_imageindex", 0, 7, 30);
			scr_lerpvar("kr_alpha", 0, 1, 15);
		});
		c_wait(30);
		c_var_instance(id, "kr_sprite", 266);
		c_var_instance(id, "kr_imageindex", 0);
		c_snd_play(snd_wing);
		c_wait(30);
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	}
}

if (con == 1 && !instance_exists(obj_cutscene_master)) {
	con = 2;
	con = 10;

	with (overlay) {
		scr_doom(self, 25);
		scr_lerpvar("image_alpha", 2, 0, 25);
	}

	scr_lerpvar("kr_alpha", 2, 0, 25);

	with (obj_platswap) {
		transition_timemax = 1;
		sound_cooldown = 999;
		global.interact = 0;
		event_user(0);
		snd_stop(snd_platswap_2);

		with (obj_plat_player) {
			grounded = true;
			groundedprev = true;
			scr_ground_checks(x, y, id);
			scr_plat_snap_to_ground();
		}
	}

	with (obj_plat_player) {
		scr_lerpvar("x", x, x + 90, 20, 1, "out");
		scr_script_delayed(scr_lerpvar, 20, "x", x + 90, x, 60, 2, "inout");
	}

	snd_play(snd_weaponpull_fast);

	if (instance_exists(overlay)) {
		var xx = obj_plat_player.x - 10;
		var yy = obj_plat_player.y;
		var dir = 1;

		with (scr_marker_ext(xx, yy, spr_vfx_directional_hit, 2 * dir, 2)) {
			var count = sprite_get_number(spr_vfx_directional_hit);
			scr_lerpvar("image_index", 0, count, 6);
			depth = -3;
			image_blend = c_black;
		}

		for (var i = 0; i < 20; i++) {
			with (scr_marker_ext(xx, yy, spr_spin_petal, 2, 2)) {
				image_speed = 0.5 - random(0.25);
				image_index = random(5);
				hspeed = (dir * (-8 - random(16))) - 10;
				vspeed = random_range(-8, 8);
				friction = 0.5;
				image_blend = c_black;
				depth = -2;
				scr_lerpvar("image_alpha", 1, 0, 15);
				scr_doom(id, 50);
			}
		}
	}

	instance_create(480, 160, obj_plat_finalflowery);

	with (instance_create(0, 0, obj_marker)) {
		depth = 2300000;
		sprite_index = spr_pxwhite;
		image_xscale = 640;
		image_yscale = 480;
		image_blend = c_black;
		image_alpha = 0.5;
	}

	for (var i = 0; i < array_length(flower_instances); i++)
		instance_destroy(other.flower_instances[i]);

	with (obj_border_controller) {
		set_border(border_dw_garden_cliff, 1);
		show_border(1);
		fade_out_overlay_layer(0, 0, 25);
	}
}

if (con == 10) {
	with (obj_parallax_background)
		autoscroll_speed = other.dashspeed;

	with (obj_parallax_cliffs)
		autoscroll_speed = other.dashspeed;

	if (!playerinit) {
		with (obj_plat_player) {
			dashing = true;
			dashsign = 1;
			static_dash = true;
			static_dash_fake_speed = other.dashspeed;
			other.playerinit = true;
		}
	}

	if (!global.pause_plat) {
		with (obj_plat_floortex_FLOOR) {
			x -= other.dashspeed;
			front_x -= other.dashspeed;

			if (x <= -80) {
				x += 80;
				front_x += 80;
			}
		}
	}
}

flower_angle += flower_accel;

if (floweryanim)
	fl_actor.image_index = (flower_angle * 0.1) % 2;

var manager = id;

with (fl_actor) {
	for (var i = 0; i < array_length(other.flower_instances); i++) {
		var xx = x + 26;
		var yy = y + 40;

		with (other.flower_instances[i]) {
			var xoffset = (sprite_get_xoffset(sprite_index) * 2) - (0.5 * sprite_width);
			var yoffset = (sprite_get_yoffset(sprite_index) * 2) - (0.5 * sprite_height);
			x = xx + lengthdir_x(manager.flower_radius, manager.flower_angle + (index * 60)) + xoffset;
			y = yy + lengthdir_y(manager.flower_radius * 0.7, manager.flower_angle + (index * 60)) + yoffset;
			y += (sin(sinertimer * 0.2) * 4);
			sinertimer++;
			depth = depthanchor - (mean(bbox_top, bbox_bottom) - (yy + 30));

			if ((sinertimer % 3) == (i % 3)) {
				with (scr_afterimage_monochrome(color, false)) {
					image_alpha = 0.2 * other.image_alpha;
					depth = other.depth + 26;
				}
			}
		}
	}

	if (sway != 0)
		y = sway + (other.fl_actor_amp * sin(current_time * 0.002));
}
