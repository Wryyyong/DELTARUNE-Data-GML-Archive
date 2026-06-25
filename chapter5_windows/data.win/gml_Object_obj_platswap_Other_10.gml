enum UnknownEnum {
	Value_0,
	Value_2 = 2
}

var lerp_in = scr_platswap_lerp_in;
var lerp_out = scr_platswap_lerp_out;
var __starting = starting_mode;

with (obj_script_delayed) {
	if (instance_exists(target)) {
		if (target.object_index == obj_platswap_helper) {
			event_user(0);
			instance_destroy(id);
		}
	}
}

if (transition_time <= 0) {
	with (obj_darkcontroller)
		charcon = 0;

	var vertical_transition = false;
	var _time = transition_timemax;

	if (mode == 0 && instance_exists(obj_mainchara)) {
		vertical_transition = obj_mainchara.used_vertical_transition;
		obj_mainchara.used_vertical_transition = false;

		if (global.start_in_platmode == UnknownEnum.Value_0)
			snd_play(snd_platswap_2);

		mode = 1;
		transition_time = transition_timemax;
		transition_time_lerp_offset = 0;

		if (transition_time > 10) {
			transition_time += 9;
			transition_time_lerp_offset = 9;
		}

		current_transition_timemax = transition_timemax;
		transition_info = [];

		with (obj_plat_floortex) {
			lerp_in("image_yscale", image_yscale, image_yscale * 0.1);
			lerp_in("y", y, y_plat);

			if (sloped) {
				lerp_in("slopeLY", slopeLY, slopeLYplat);
				lerp_in("slopeRY", slopeRY, slopeRYplat);
			}
		}

		if (!instance_exists(obj_plat_player))
			instance_create(obj_mainchara.x, obj_mainchara.y, obj_plat_player);

		prop_player = -4;
		var _ychanger;

		with (obj_mainchara) {
			autorun = 0;
			cutscene = 1;
			visible = 0;
			other.prop_player = instance_create(x + 19, y + 38, obj_platswap_prop);

			with (other.prop_player) {
				depth = other.depth;
				image_speed = 0.25;
				set_entity_depth = obj_plat_player.id;

				switch (global.facing) {
					case 3:
						image_xscale = -2;
						break;

					case 1:
						image_xscale = 2;
						break;
				}
			}

			_ychanger = instance_place(x, y, obj_plat_floortex);
		}

		with (obj_plat_player) {
			hitstop = -1;
			ground = -4;
			grounded = 0;
			groundedprev = 0;
			hspeed = 0;
			vspeed = 0;

			if (global.plat_vspeed != -999) {
				vspeed = global.plat_vspeed;
				global.plat_vspeed = -999;
			}

			if (global.plat_hspeed != -999) {
				hspeed = global.plat_hspeed;
				global.plat_hspeed = -999;
			}

			stored_hspeed = 0;
			stored_vspeed = 0;
			climbing = 0;
			attacking = 0;
			sprite_index = spr_kris_plat_idle;
			x = obj_mainchara.x + 19;
			y = obj_mainchara.y + 38;

			if (_time > 1) {
				var statue = instance_nearest(x, y, obj_platswap_statue);

				if (instance_exists(statue) && point_distance(statue.x, statue.y, x, y) < 120)
					x = statue.x;
			}

			dif_x = 0;
			dif_y = 0;

			if (vspeed == 0 && instance_exists(_ychanger))
				y = _ychanger.y_plat - 38;

			if (instance_place(x, y, obj_plat_block)) {
				repeat (60) {
					y -= 4;

					if (!instance_place(x, y, obj_plat_block))
						break;
				}
			}

			if (vspeed == 0) {
				ground = scr_ground_checks(x, bbox_bottom, 706);
				scr_plat_snap_to_ground();
				grounded = true;
				groundedprev = 1;
				land_anim = -1;
			}

			attacking = 0;
			image_xscale = other.prop_player.image_xscale;
		}

		with (prop_player) {
			lerp_in("x", x, obj_plat_player.x);

			if (_time > 25) {
				lerp_in("y", y, obj_plat_player.y);
			} else {
				scr_lerpvar("y", y, obj_plat_player.y - 20, _time - 2, 3, "inout");
				scr_script_delayed(scr_lerpvar, _time - 1, "y", obj_plat_player.y - 20, obj_plat_player.y, 10, -1, "in");
			}

			sprite_index = spr_kris_jump_down;
			image_speed = 0.25;
		}

		if (!instance_exists(obj_plat_camera)) {
			var _camera = instance_create(camerax() + (0.5 * camerawidth()), cameray() + (0.5 * cameraheight()), obj_plat_camera);
			_camera.target = prop_player;
			_camera.nudgex = obj_mainchara.nudgex;
			_camera.nudgey = obj_mainchara.nudgey;
			_camera.lerptime_h = 15;
			_camera.lerptime_v = 15;
		}

		if (instance_exists(obj_plat_camera)) {
			camera_set_view_target(view_camera[0], obj_plat_camera.id);
			camera_set_view_border(view_camera[0], 640, 480);
			obj_plat_camera.target = prop_player;
		}

		var _y_ground = obj_plat_player.bbox_bottom;

		with (obj_caterpillarchara) {
			var _name = name;
			var platchara = instance_create(x, y, obj_plat_follower);

			with (platchara) {
				switch (_name) {
					case "susie":
						get_preset(1);
						break;

					case "ralsei":
						get_preset(2);
						break;
				}
			}

			var prop_follower = instance_create(x + 24, y + 46, obj_platswap_prop);
			prop_follower.set_entity_depth = id;
			prop_follower.image_speed = 0.25;
			prop_follower.name = _name;
			prop_follower.depth = depth;

			with (platchara) {
				if (__starting == 0) {
					if (other.name == "susie") {
						xoff = -40;
						sprite_index = spr_plat_susie_fall;
					}

					if (other.name == "ralsei") {
						xoff = 40;
						sprite_index = spr_plat_ralsei_fall;
					}

					x = obj_plat_player.x + xoff;
					y = obj_plat_player.bbox_bottom - bbox_bottom_r;
				}

				if (instance_exists(_ychanger))
					y = _ychanger.y_plat - bbox_bottom_r;

				if (instance_place(x, y, obj_plat_block)) {
					repeat (30) {
						y -= 4;

						if (!instance_place(x, y, obj_plat_block))
							break;
					}

					if (instance_place(x, y, obj_plat_block)) {
						var ii = 30;

						for (var i = 0; i <= ii; i++) {
							var _x = lerp(x, obj_plat_player.x, i / ii);
							var _y = lerp(y, obj_plat_player.y, i / ii);

							if (!instance_place(_x, _y, obj_plat_block)) {
								x = _x;
								y = _y;
								break;
							}
						}
					}
				}

				attacking = 0;

				if (global.start_in_dashmode == UnknownEnum.Value_0) {
					switch (global.facing) {
						case 3:
							image_xscale = -2;
							break;

						case 1:
							image_xscale = 2;
							break;
					}
				}

				dif_x = 0;
				dif_y = 0;
			}

			with (prop_follower) {
				sprite_index = platchara.sprite_index;
				image_speed = 0.25;

				if (__starting == 0) {
					if (other.name == "susie")
						xoff = -40;

					if (other.name == "ralsei")
						xoff = 40;

					lerp_in("x", x, obj_plat_player.x + xoff);

					if (_time > 25) {
						lerp_out("y", y, platchara.y);
					} else {
						scr_lerpvar("y", y, platchara.y - 30, _time - 6, 3, "inout");
						scr_script_delayed(scr_lerpvar, _time - 6, "y", platchara.y - 30, platchara.y, 14, -1, "in");
					}
				}
			}
		}

		with (obj_platswap_helper) {
			var swap = other;

			for (var i = 0; i < array_length(shift_objects); i++) {
				obj_id = shift_objects[i];

				if (!init) {
					init_depth = depthinits[i];
					init_platmode();
				}

				with (obj_id) {
					set_floortex_obj_yplat();
					lerp_in("y", y, y_plat);

					if (swap.depthfade) {
						var merge1 = 1 - (((y_plat - y_ow) / 1000) * swap.darkenstrength);
						var alpha1 = 1;

						if (merge1 > 1) {
							alpha1 = 2 - (merge1 * swap.fadestrength);
							merge1 = 1;
						}

						__rem_blend = image_blend;
						__rem_alpha = image_alpha;
						var _col = merge_color(swap.fog_color, image_blend, merge1);
						scr_lerpcol("image_blend", image_blend, _col, _time);
						lerp_in("image_alpha", image_alpha, alpha1 * __rem_alpha);
					}
				}
			}

			init = true;
		}

		with (obj_papergrass) {
			set_floortex_obj_yplat();
			lerp_in("y", y, y_plat);
		}

		with (obj_fusuma_render_helper)
			lerp_in("y", y, plat_y_offset);

		with (obj_rock3d) {
			set_floortex_obj_yplat();
			lerp_in("y", y, y_plat);
		}

		with (obj_dash_ramp) {
			lerp_in("y", y, y_plat + y_depth_plat);
			lerp_in("y_back", y_back, y_plat);
		}

		with (obj_platswap_walltex)
			lerp_in("y", y, y_plat);

		with (obj_platswap_statue) {
			set_floortex_obj_yplat();
			lerp_in("y", y, y_plat);
			lerp_in("image_yscale", image_yscale, yscale_plat);
		}

		with (obj_torigate) {
			lerp_in("y", y, y_plat);
			lerp_in("y_top", y_top, y_top_plat);
			lerp_in("yscale_top", yscale_top, yscale_top_plat);

			with (back_spr)
				lerp_in("y", y, y_plat);
		}

		instance_destroy(obj_mainchara);

		with (obj_caterpillarchara)
			instance_destroy();

		if (transition_timemax > 1) {
			instance_destroy(obj_plat_player);

			with (obj_plat_follower)
				instance_destroy();
		} else {
			with (obj_platswap_prop)
				instance_destroy();

			with (obj_plat_follower) {
				caterpillarmode = 0;

				if (!vertical_transition)
					x -= (80 * sign(obj_plat_player.hspeed));
				else
					y -= (140 * sign(obj_plat_player.vspeed));

				scr_script_delayed(init_caterpillarmode, 1);
				grounded = obj_plat_player.grounded;
				important_blend = 0;
				ground = obj_plat_player.ground;

				if (grounded)
					scr_plat_snap_to_ground();

				groundedprev = grounded;
				land_anim = -1;
				var _t = caterpillardist;
			}
		}
	} else if (instance_exists(obj_plat_player)) {
		var _statue = -4;

		if (global.start_in_platmode != UnknownEnum.Value_2 && transition_timemax > 1)
			snd_play(snd_platswap_1);

		global.start_in_platmode = UnknownEnum.Value_0;
		mode = 0;
		transition_time = transition_timemax;
		_time = transition_timemax;
		transition_time_lerp_offset = 0;
		current_transition_timemax = transition_timemax;
		transition_info = [];

		if (instance_exists(obj_plat_floortex)) {
			with (obj_plat_floortex) {
				lerp_out("image_yscale", image_yscale, yscale_ow);
				lerp_out("y", y, y_ow);

				if (sloped) {
					lerp_out("slopeLY", slopeLY, 0);
					lerp_out("slopeRY", slopeRY, 0);
				}
			}
		}

		instance_create(x, y, obj_mainchara);
		global.facing = 0;
		var _ychanger, _floortex;

		with (obj_plat_player) {
			_ychanger = instance_place(x, y, obj_platswap_overh_ystart);
			_floortex = instance_place(x, y + 20, obj_plat_floortex);
			other.prop_player = instance_create_depth(x, y, depth, obj_platswap_prop);
		}

		with (obj_mainchara) {
			depth = obj_plat_player.depth;
			x = obj_plat_player.x - 19;

			if (instance_exists(_ychanger) && obj_plat_player.grounded)
				y = _ychanger.y - 38;
			else
				y = obj_plat_player.y - 38;

			if (instance_exists(_floortex))
				y = _floortex.y_ow - 38 - 38;

			with (obj_platswap_statue) {
				if (hit) {
					_statue = id;

					if (floating) {
						with (obj_markerAny) {
							if (image_index == other.recovermarker) {
								_statue = id;
								y_ow = y;
								break;
							}
						}
					}
				}
			}

			if (instance_exists(_statue)) {
				x = _statue.x - 18;
				y = _statue.y_ow - 24 - 19;
			}

			if (instance_place(x, y, obj_solidblock)) {
				var _good = 0;

				for (var j = 1; j <= 12; j++) {
					for (var i = 0; i < 8; i++) {
						var _x = x + lengthdir_x(j * 4, (i * 45) - 90);
						var _y = y + (lengthdir_y(j * 4, (i * 45) - 90) / 2);

						if (!instance_place(_x, _y, obj_solidblock)) {
							x = _x;
							y = _y;
							_good = 1;
							break;
						}
					}

					if (_good)
						break;
				}
			}
		}

		with (prop_player) {
			image_xscale = obj_plat_player.image_xscale;
			sprite_index = obj_plat_player.sprite_index;
			image_index = obj_plat_player.image_index;
			image_speed = 0.25;
			lerp_out("x", x, obj_mainchara.x + 17);
			lerp_out("y", y, obj_mainchara.y + 38);
		}

		if (instance_exists(obj_plat_camera)) {
			camera_set_view_target(view_camera[0], 221);
			obj_plat_camera.target = prop_player;
		}

		if (instance_exists(obj_plat_follower)) {
			with (obj_plat_follower) {
				sprite_index = spr_idle;
				fallen_in_pit = 0;
				physics = true;
				act_busy = false;
				attacking = 0;
				respawn_leap = 0;
				var caterpillar = instance_create(x, y, obj_caterpillarchara);
				caterpillar.name = name;
				_ychanger = instance_place(x, y, obj_platswap_overh_ystart);
				var prop_follower = instance_create_depth(x, y, depth, obj_platswap_prop);

				with (caterpillar) {
					prop_follower.name = name;
					depth = other.depth;
					x = other.x - 24;

					if (instance_exists(_ychanger) && other.grounded)
						y = _ychanger.y - 46;
					else
						y = other.y - 46;

					if (instance_exists(_statue)) {
						if (name == "susie") {
							x = _statue.x - 62;
							y = _statue.y_ow - 18 - 48;
							global.cinstance[0] = id;
						} else if (name == "ralsei") {
							x = _statue.x + 16;
							y = _statue.y_ow - 18 - 44;
							global.cinstance[1] = id;
						}
					}
				}

				with (prop_follower) {
					sprite_index = other.spr_fall;
					image_speed = 0.25;
					lerp_out("x", x, caterpillar.x + 24);
					lerp_out("y", y, caterpillar.y + 46);
				}
			}
		}

		if (instance_exists(obj_platswap_helper)) {
			with (obj_platswap_helper) {
				var plat = other;

				for (var i = 0; i < array_length(shift_objects); i++) {
					obj_id = shift_objects[i];

					if (!init) {
						init_depth = depthinits[i];
						init_platmode();
					}

					if (instance_exists(obj_id)) {
						with (obj_id) {
							lerp_out("y", y, y_ow);

							if (plat.depthfade) {
								if (!variable_instance_exists(id, "__rem_blend"))
									__rem_blend = 16777215;

								if (!variable_instance_exists(id, "__rem_alpha"))
									__rem_alpha = 1;

								scr_lerpcol("image_blend", image_blend, __rem_blend, _time);
								lerp_out("image_alpha", image_alpha, __rem_alpha);
							}
						}
					}
				}
			}
		}

		with (obj_fusuma_render_helper)
			lerp_in("y", y, 0);

		with (obj_papergrass)
			lerp_out("y", y, y_ow);

		with (obj_rock3d)
			lerp_out("y", y, y_ow);

		with (obj_dash_ramp) {
			lerp_out("y", y, y_ow + y_depth);
			lerp_out("y_back", y_back, y_ow);
		}

		with (obj_platswap_statue) {
			lerp_out("y", y, y_ow);
			lerp_out("image_yscale", image_yscale, yscale_ow);
		}

		with (obj_platswap_walltex)
			lerp_out("y", y, y_overwrld);

		with (obj_torigate) {
			lerp_out("y", y, y_ow);
			lerp_out("y_top", y_top, y_top_ow);
			lerp_out("yscale_top", yscale_top, yscale_top_ow);

			with (back_spr)
				lerp_out("y", y, y_ow);
		}

		with (obj_mainchara)
			instance_destroy();

		with (obj_caterpillarchara)
			instance_destroy();

		with (obj_plat_player)
			instance_destroy();

		with (obj_plat_follower)
			deactivate();
	}
} else {
}
