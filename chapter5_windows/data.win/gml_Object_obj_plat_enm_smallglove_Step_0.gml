if (!instance_exists(obj_plat_player)) {
	hit = 1;
	instance_destroy();
	exit;
}

if (global.pause_plat)
	exit;

if (standby) {
	if (!collision_circle(xstart, ystart, 10, obj_plat_player, false, true) && !collision_circle(x, y, 16, obj_plat_player, false, true)) {
		standby = false;
		su_act.active = true;
	} else {
		su_act.active = false;
	}
}

if (!this_frame_overlap)
	hit_timer = 0;

this_frame_overlap = false;
stored_speed = speed;
fusuma_bounce = false;

if (con == -1) {
	timer++;

	if (timer == 1)
		scr_lerpvar("image_angle", random_range(0, 360), random_range(720, 1080), 25, 2, "out");

	if (timer == 10)
		scr_plat_depthcast();

	if (timer >= 21) {
		direction = image_angle;
		speed += 0.05;
	} else {
		hspeed *= 0.93;
		vspeed *= 0.93;
	}

	if (timer == 31) {
		con = 0;
		timer = 0;
		su_act.blocked = false;
		var spd = speed;
		var dir = direction;
		speed = 0;
		hspeed = lengthdir_x(spd, dir);
		vspeed = lengthdir_y(spd, dir);
		image_angle = point_direction(0, 0, hspeed, vspeed);
		depth -= 1;
	}
}

if (!init) {
	scr_plat_depthcast();
	init = 1;

	if (movepattern == 7)
		flip = -spawn_direction;
} else if (con == 0 || con == 0.5) {
	timer++;
	su_act.blocked = parallax_depth > 0;
	var str = lerp(0, 0.4, clamp01(timer / 30));
	var dir = direction;
	var bypass_wall_check = false;

	if (spawn_direction != 0) {
		hspeed = cos(degtorad(timer * 3)) * spawn_direction * 4;
		vspeed = (-2 + ease_inout_quad(timer / 60, 0, 2, 1)) - (cos(degtorad(min(270, (timer + 10) * 5))) * 3);
		parallax_depth = max(parallax_depth - 0.003, 0);
		image_blend = merge_color(c_white, c_gray, 0.3 * (parallax_depth > 0));

		if (timer >= 60) {
			damage = 1;
			image_blend = c_white;
			parallax_depth = 0;
			timer = 0;
			spawn_direction = 0;
		}
	} else if (movepattern == -1) {
		hspeed = scr_approach(hspeed, lengthdir_x(5, dir), str);
		vspeed = scr_approach(vspeed, lengthdir_y(5, dir), str);
	} else if (movepattern == 0) {
		sinetimer++;
		hspeed = 0;
		vspeed = (sin(sinetimer / 30) - sin((sinetimer - 1) / 30)) * 120;
	} else if (movepattern == 1) {
		sinetimer++;
		hspeed = (sin(sinetimer / 30) - sin((sinetimer - 1) / 30)) * 120;
		vspeed = 0;
	} else if (movepattern == 2 && home != -4) {
		sinetimer++;
		var amp = sin(degtorad(sinetimer * 1)) * 120;
		var xx = home.x + (sin(sinetimer / 8) * amp);
		var yy = home.y + (cos(sinetimer / 8) * amp);
		hspeed = xx - x;
		vspeed = yy - y;
		bypass_wall_check = true;
	} else if (movepattern == 3) {
		if (home != -4) {
			sinetimer++;
			var amp = sin(degtorad(sinetimer * 1)) * 20;
			var xx = home.x + (sin(sinetimer / 8) * amp);
			var yy = home.y + (cos(sinetimer / 8) * amp);
			hspeed = xx - x;
			vspeed = yy - y;
			bypass_wall_check = true;
		} else {
			speed = scr_approach(speed, 4, 0.3);
			bypass_wall_check = true;

			with (instance_place(x, y, obj_plat_fusumawall)) {
				if (extflag == "bouncy")
					other.fusuma_bounce = true;
			}

			if (place_meeting(x, y, obj_plat_block) || fusuma_bounce)
				event_user(9);
		}
	} else if (movepattern == 4) {
		if (movestate == 0) {
			image_xscale = 1;
			image_yscale = 1;
			image_index = 0;
			hspeed *= 0.93;
			vspeed *= 0.93;
			image_angle = 270;
			ystart = y;

			if (shake > 0)
				shake--;

			if (movetimer >= 6 && collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 300, obj_plat_player, false, true)) {
				movestate = 1;
				movetimer = 0;
				image_index = 2;
			} else if (collision_rectangle(bbox_left - 100, bbox_top - 100, bbox_right + 100, bbox_bottom + 400, obj_plat_player, false, true)) {
				image_index = 1;

				if (movetimer == 0)
					shake = 3;

				movetimer++;
			} else {
				movetimer = 0;
			}
		} else if (movestate == 1) {
			movetimer++;
			image_index = 2;
			physics = true;
			vspeed = lerp(0, 28, ease_in_back(clamp01(movetimer / 6), 0, 1, 1));
			max_fallspeed = vspeed;
			event_inherited();

			if (grounded) {
				snd_play(snd_whack_absurdlyloud, 0.1, 1.7);
				movestate = 2;
				movetimer = 0;
				physics = false;
				remy = y;
				shake = 4;
				var anim = instance_create(x - 20, bbox_bottom, obj_animation);

				with (anim) {
					sprite_index = spr_plat_impact_shatter;
					image_xscale = -1;
					image_yscale = 1;
					depth = other.depth + 1;
				}

				anim = instance_create(x + 20, bbox_bottom, obj_animation);

				with (anim) {
					sprite_index = spr_plat_impact_shatter;
					image_xscale = 1;
					image_yscale = 1;
					depth = other.depth + 1;
				}
			}
		} else if (movestate == 2) {
			movetimer++;

			if (movetimer >= 20) {
				image_index = 0;
				y = lerp(remy, ystart, ease_inout_quad((movetimer - 20) / 30, 0, 1, 1));
			}

			if (shake > 0)
				shake--;

			if (movetimer == 50) {
				movestate = 0;
				movetimer = 0;
			}
		}
	} else if (movepattern == 5) {
		image_angle = 0;

		if (speedmultiplier < 1)
			speedmultiplier = scr_approach(speedmultiplier, 1, 0.015);

		var inc = 5 * speedmultiplier;
		sinetimer += (inc * freq_mult);
		var rad = degtorad(sinetimer);
		hspeed = (sin(rad) - sin(degtorad(sinetimer - inc))) * 180 * flip * freq_mult;
		vspeed = 0;
		var fore = false;
		sprite_index = spr_forange_glove3d;
		image_xscale = lerp(0.5, 1, min(1, 0.75 + (0.5 * sin(rad + 4.71238898038469))));
		image_yscale = lerp(0.5, 1, min(1, 0.75 + (0.5 * sin(rad + 4.71238898038469))));
		var radsin = sinetimer % 360;

		if (radsin < 105) {
			image_index = lerp(3, 0, radsin / 120);
			image_xscale = flip * abs(image_xscale);
		} else if (radsin < 195) {
			image_index = lerp(0, 3, (radsin - 90) / 90);
			image_xscale = -flip * abs(image_xscale);
		} else if (radsin < 285) {
			image_index = lerp(3, 6, (radsin - 180) / 90);
			image_xscale = -flip * abs(image_xscale);
		} else {
			image_index = lerp(6, 3, (radsin - 270) / 90);
			image_xscale = flip * abs(image_xscale);
		}

		if (!standby && (sinetimer % 360) >= 90 && (sinetimer % 360) <= 270)
			fore = true;

		if (fore && place_meeting(x, y, obj_plat_player)) {
			if (!obj_plat_player.hurt && !obj_plat_player.invincible && con == 0 && damage > 0) {
				this_frame_overlap = true;
				hit_timer++;

				if (hit_timer >= 3) {
					h_knockback = 12 * sign(hspeed);
					v_knockback = lengthdir_y(3, image_angle) - 8;
					snd_play(snd_punchmed);
					snd_play(snd_squeaky);

					with (obj_plat_player) {
						do_kb = true;
						hurt_type = 1;
						get_hurt(20, other.h_knockback, other.v_knockback, 1);
						do_hitstop(4);

						with (scr_plat_vfx(7357)) {
							image_xscale = choose(1, -1);
							image_yscale = choose(1, -1);
							image_angle = choose(0, 90, 180, 270);
						}
					}
				}
			}
		}

		su_act.active = fore;
		su_act.blocked = fore == false;
		image_alpha = scr_approach(image_alpha, 1, speedmultiplier * 2);

		if (fore) {
			if (damage == 0)
				scr_plat_wallcast();

			image_blend = merge_color(image_blend, c_white, 0.7);
			damage = 1;
		} else {
			image_blend = merge_color(image_blend, c_gray, 0.7);
			damage = 0;
			depth = 1525000;
		}
	} else if (movepattern == 6) {
		dir = floor(point_direction(x, y, obj_plat_player.x, obj_plat_player.y - 20) / 45) * 45;
		var li = ds_list_create();
		instance_place_list(x, y, 1406, li, false);

		for (var i = 0; i < ds_list_size(li); i++) {
			var gl = ds_list_find_value(li, i);

			if (gl != self) {
				var diff = angle_difference(dir, gl.direction);
				dir += (22.5 * sign(diff));
			}
		}

		ds_list_destroy(li);
		hspeed = scr_approach(hspeed, lengthdir_x(5, dir), str);
		vspeed = scr_approach(vspeed, lengthdir_y(5, dir), str);
	} else if (movepattern == 7) {
		sinetimer += 2;
		hspeed = (sin(sinetimer / 30) - sin((sinetimer - 1) / 30)) * 60 * flip;
		vspeed = 0;
	} else if (movepattern == 8) {
		image_angle = 270;
		vspeed = 4;
		bypass_wall_check = true;

		if (y > (cameray() + 700))
			instance_destroy();
	} else if (movepattern == 999) {
		if (home != -4) {
			sinetimer++;
			var amp = 4;
			var xx = home.x + (sin(sinetimer / 8) * amp);
			var yy = home.y + (cos(sinetimer / 8) * amp);
			hspeed = xx - x;
			vspeed = yy - y;
			bypass_wall_check = true;
		}
	}

	if (!bypass_wall_check) {
		if (place_meeting(x, y + vspeed, obj_plat_block)) {
			vspeed = max(1, abs(vspeed * 0.8)) * sign(ystart - y);

			if (breaks_on_wall_contact) {
				hit = 1;
				instance_destroy();
			}
		}

		if (place_meeting(x + hspeed, y, obj_plat_block)) {
			hspeed = max(1, abs(hspeed * 0.8)) * sign(xstart - x);

			if (breaks_on_wall_contact) {
				hit = 1;
				instance_destroy();
			}
		}
	}

	if (speed > 6 && spawn_direction == 0 && !is_culled) {
		with (scr_afterimage()) {
			image_xscale = other.image_xscale * other.xscale_mod;
			image_yscale = other.image_yscale * other.yscale_mod;
			image_alpha = 0.3;
		}
	} else if (con == 0.5) {
		con = 0;
		timer = 0;
	}

	xscale_mod = scr_approach(xscale_mod, 1, 0.05);
	yscale_mod = scr_approach(yscale_mod, 1, 0.05);

	if (movepattern != 4 && movepattern != 5)
		image_angle = point_direction(0, 0, hspeed, vspeed);
} else if (con == 1) {
	timer++;
	event_inherited();

	if (timer >= stun_duration) {
		con = 1.5;
		timer = 0;

		if (movepattern == 3)
			home = -4;

		if (movepattern == 5)
			con = 0;
	}

	if (movepattern == 5) {
		var fore = false;

		if (!standby && (sinetimer % 360) >= 90 && (sinetimer % 360) <= 270)
			fore = true;

		if (fore) {
			if (damage == 0 && !is_culled)
				scr_plat_wallcast();

			image_blend = merge_color(image_blend, c_white, 0.7);
			damage = 1;
		} else {
			image_blend = merge_color(image_blend, c_gray, 0.7);
			damage = 0;
			depth = 1525000;
		}
	}
} else if (con == 1.5) {
	timer++;
	shake = 0;

	if (timer >= 1) {
		speed += 0.55;
		image_angle += 2.5;
		direction = image_angle;

		with (instance_place(x, y, obj_plat_fusumawall)) {
			if (extflag == "bouncy")
				other.fusuma_bounce = true;
		}

		if (place_meeting(x, y, obj_plat_block) || fusuma_bounce)
			event_user(9);
	}

	if (speed >= 5) {
		con = 0;
		timer = 0;
		var spd = speed;
		var dir = direction;
		speed = 0;
		hspeed = lengthdir_x(spd, dir);
		vspeed = lengthdir_y(spd, dir);
		image_angle = point_direction(0, 0, hspeed, vspeed);
	}
}

if (con < 2) {
	if (instance_exists(obj_plat_player))
		hit_angle = point_direction(obj_plat_player.x, obj_plat_player.y, x, y);
}

if (con == 2) {
	hp = 0;
	su_act.blocked = true;
	shake = 0;
	timer++;

	if (timer == 1)
		direction = hit_angle;

	if (timer == 4 && queue_sound) {
		var snd = snd_play(snd_criticalswing, 0.7, 1.15);
		snd_pitch_time(snd, 0.9, 20);
		queue_sound = false;
	}

	if (timer <= 20) {
		xscale_mod = 1 - (cos(degtorad((timer / 20) * 270)) * 0.05 * (20 - timer));
		yscale_mod = 1 + (cos(degtorad((timer / 20) * 270)) * 0.05 * (20 - timer));
	}

	if (timer >= 1) {
		var maxspeed = 30;
		var accel = 5.5;
		var lastdir = direction;

		if (!superstrong) {
			maxspeed = 32 - (timer * 1.2);
			accel = 5.5;
		}

		if (extrasturdy)
			maxspeed = 26;

		speed = scr_approach(speed, maxspeed, accel);

		if (movepattern == 3) {
			if (maxspeed <= 4 && timer >= 20) {
				speed = 4;
				con = 0;
				timer = 0;
				home = -4;
				exit;
			}
		}

		if (maxspeed <= 0) {
			hit = 1;
			instance_destroy();
			exit;
		}

		if (!is_culled) {
			with (scr_afterimage()) {
				image_xscale = other.image_xscale * other.xscale_mod;
				image_yscale = other.image_yscale * other.yscale_mod;
				image_alpha = 0.3;
			}
		}

		if (superstrong) {
			xscale_mod = scr_approach(xscale_mod, 1.3, 0.1);
			yscale_mod = scr_approach(yscale_mod, 0.7, 0.1);
		}

		image_angle = direction;

		with (obj_fusuma_door) {
			if (floor_relative && !destroyed) {
				if (other.x > bbox_left && other.x < bbox_right && other.y > (bbox_top - (40 * image_yscale)) && other.y < bbox_bottom) {
					destroy();

					with (other)
						timer = 0;
				}
			}
		}

		if (can_break_fusuma) {
			var fusumalist = ds_list_create();
			instance_place_list(x, y, 1060, fusumalist, false);

			for (var i = 0; i < ds_list_size(fusumalist); i++) {
				with (ds_list_find_value(fusumalist, i)) {
					if (can_hit && !destroyed) {
						if (other.extrasturdy)
							reduced_effects = true;

						event_user(3);

						if (extflag == "bouncy")
							other.fusuma_bounce = true;

						other.timer = 0;
					}
				}
			}

			ds_list_destroy(fusumalist);
		}

		if (place_meeting(x, y, obj_plat_block) || fusuma_bounce) {
			hit = 1;

			if (!superstrong) {
				if (movepattern == 3)
					timer = 12;
				else
					timer = 2;
			}

			var destroy_self = bounces >= (3 + (3 * extrasturdy)) && movepattern != 3;
			var wall = instance_place(x, y, obj_plat_orangewall);

			if (wall != -4) {
				if (!wall.is_broken) {
					with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
						sprite_index = spr_smokepuff;
						image_speed = 2;
					}

					var _impacty = y - wall.y;

					with (wall)
						break_wall(_impacty, other.image_angle);

					with (instance_create(x, y, obj_animation)) {
						depth = wall.depth - 5;
						sprite_index = spr_plat_orangewall_break;
						image_speed = 0.5;
						scr_darksize();
						image_angle = other.image_angle;
						scr_lerpvar("image_alpha", 1, 0, 10);
					}

					var _radius = max(_impacty - wall.bbox_top, wall.bbox_bottom - _impacty);

					for (var i = 0; i < 16; i++) {
						var xx = wall.x;
						var yy = random_range(wall.bbox_top, wall.bbox_bottom);
						var paperscraps = instance_create_depth(xx, yy, wall.depth + 1, obj_marker_fancy);

						with (paperscraps) {
							sprite_index = choose(spr_plat_paperscraps_1, spr_plat_paperscraps_2, spr_plat_paperscraps_3, spr_plat_paperscraps_4, spr_plat_paperscraps_5);
							image_speed = random_range(0.2, 0.25);
							var dir = 1;

							if (other.hit_angle >= 90 && other.hit_angle <= 270)
								dir = -1;

							var _dist = abs(yy - other.y);
							var _delay = round(scr_ease_out(_dist / _radius, 2) * 6);

							if (_delay > 0) {
								visible = false;
								scr_var_delay("hspeed", random_range(6, 16) * dir, _delay);
								scr_var_delay("vspeed", random_range(-3, 1), _delay);
								scr_var_delay("visible", true, _delay);
							} else {
								hspeed = random_range(6, 16) * dir;
								vspeed = random_range(-3, 1);
							}

							step_func = function() {
								if (!global.pause_plat) {
									hspeed *= 0.92;

									if (abs(hspeed) < 6)
										vspeed = min(vspeed + 0.2, 2);
								}
							};

							var doomtime = random_range(16, 34) + _delay;
							scr_lerpvar("image_alpha", 2 + (_delay / doomtime), 0, doomtime);
							scr_doom(self, doomtime);
						}
					}

					instance_destroy();

					if (other.superstrong)
						destroy_self = true;
				}
			}

			if (destroy_self) {
				instance_destroy();
			} else {
				bounces++;
				event_user(9);
				hit_angle = image_angle;
				snd_stop(snd_jump);
				snd_stop(snd_whack_absurdlyloud);
				snd_play(snd_jump, 0.4, 1.3);
				snd_play(snd_whack_absurdlyloud, 0.1, 1.3);

				repeat (4) {
					with (instance_create(x, y, obj_animation)) {
						sprite_index = spr_plat_impact_splash;
						direction = lastdir + 180 + random_range(45, -45);
						speed = random_range(3, 12);
						friction = 0.8;
						image_speed = 0.6;
						image_angle = direction;
						image_blend = c_orange;
					}
				}
			}
		}
	}
}

if (instance_exists(obj_plat_player)) {
	if (point_distance(x, y, obj_plat_player.x, obj_plat_player.y) > 800)
		instance_destroy();
}
