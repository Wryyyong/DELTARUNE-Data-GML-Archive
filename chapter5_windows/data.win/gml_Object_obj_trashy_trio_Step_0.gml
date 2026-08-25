enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

back = scr_approach(back, 0, 1);

if (scr_debug()) {
	if (keyboard_check_pressed(vk_control)) {
		with (scr_mercyadd(myself, 98)) {
			x += 40;
			y -= 20;
			ystart = x;
			ystart = y;
		}
	}
}

if (global.monster[myself] == 1) {
	if (global.mnfight == 2 && global.turntimer <= -15 && global.mercymod[myself] >= 99 && fight_type != "over") {
		fight_type = "over";
		msgset_add_func(function() {
			mus_volume(global.batmusic[1], 0, 60);

			with (trashy_marker) {
				idlesprite = spr_npc_trashy_battle;
				x = xstart;
			}

			with (obj_bullet_trash_small) {
				scr_lerpvar("image_alpha", 1, 0, 15);
				scr_doom(id, 15);
			}

			pippins_marker = instance_create_depth(camerax() + 632 + 10, cameray() + 180, depth - 1, obj_marker);
			pluey_marker = instance_create_depth(camerax() + 646 + 10, cameray() + 150, depth - 1, obj_marker);
			jongler_marker = instance_create_depth(camerax() + 692 + 10, cameray() + 96, depth - 1, obj_marker);
			lanino_marker = instance_create(camerax() + 480 + 200, cameray() + 46, obj_marker_fancy);
			elnina_marker = instance_create(camerax() + 510 + 200, cameray() + 180, obj_marker_fancy);
			rouxls_marker = instance_create(camerax() + 495 + 200, cameray() + 113, obj_marker_fancy);

			with (lanino_marker) {
				alpha = 0;
				sprite_index = spr_lanino_idle_left;
				scr_darksize();

				draw_func = function() {
					draw_self();
					d3d_set_fog(true, c_white, 1, 1);
					draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, alpha);
					d3d_set_fog(false, c_white, 1, 1);
				};
			}

			with (elnina_marker) {
				alpha = 0;
				sprite_index = spr_elnina_idle_left;
				scr_darksize();

				draw_func = function() {
					draw_self();
					d3d_set_fog(true, c_white, 1, 1);
					draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, alpha);
					d3d_set_fog(false, c_white, 1, 1);
				};
			}

			with (rouxls_marker) {
				sprite_index = spr_rouxls_lefthandup;
				scr_darksize();
			}

			with (pippins_marker) {
				pippin_squad = true;
				sprite_index = spr_pippins_aggravated;
				image_speed = 0;
				scr_darksize();
			}

			with (pluey_marker) {
				pippin_squad = true;
				sprite_index = spr_mike_m;
				image_speed = 0.16666666666666666;
				scr_darksize();
			}

			with (jongler_marker) {
				pippin_squad = true;
				sprite_index = spr_mike_l;
				image_speed = 0.16666666666666666;
				scr_darksize();
			}
		});
		msgset_add(s_post_1, camerax() + 620, function() {
			return pippins_marker.y - 10;
		}, 10, 50, function() {
			with (trashy_marker) {
				image_xscale *= -1;
				x += 144;
			}

			with (ball_marker)
				image_xscale = -1;
		});
		msgset_add_func(function() {
			with (trashy_marker)
				scr_lerpvar("x", x, x - 180, 30);

			with (ball_marker)
				scr_lerpvar("x", x, x - 180, 30);

			with (nubert_marker)
				scr_lerpvar("x", x, x - 180, 30);

			with (obj_marker) {
				if (variable_instance_exists(id, "pippin_squad"))
					scr_lerpvar("x", x, x - 190, 30);
			}

			talked = -1;
			scr_var_delay("talked", 1, 50);
		});
		msgset_add(s_post_2, function() {
			return pippins_marker.x + 36;
		}, function() {
			return pippins_marker.y - 10;
		}, 13, 50);
		msgset_add(s_post_3, function() {
			return pippins_marker.x + 36;
		}, function() {
			return pippins_marker.y - 10;
		}, 13, 50);
		msgset_add(s_post_4, function() {
			return trashy_marker.x - 72;
		}, function() {
			return trashy_marker.y - 10;
		}, 13, 50);
		msgset_add(s_post_5, function() {
			return pippins_marker.x + 36;
		}, function() {
			return pippins_marker.y - 10;
		}, 13, 50);
		msgset_add_func(function() {
			with (nubert_marker) {
				idlesprite = spr_npc_nubert_super_burrow;
				siner = 0;
				image_goal = 6;
			}

			snd_play(snd_jump);

			with (pippins_marker) {
				sprite_index = spr_pippins_attack;
				image_index = 0;
				image_speed = 0.5;
				scr_lerpvar("y", y, y - 30, 15, 1, "out");
				scr_lerpvar("x", x, x - 210, 15, 2, "in");
			}

			with (jongler_marker)
				scr_lerpvar("x", x, x - 210, 15);

			with (pluey_marker)
				scr_script_delayed(scr_lerpvar, 3, "x", x, x - 210, 12);

			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add_func(function() {
			with (obj_marker) {
				if (variable_instance_exists(id, "pippin_squad"))
					visible = false;
			}

			with (trashy_marker)
				visible = false;

			with (ball_marker) {
				image_xscale = 1;
				scr_lerpvar("timer_speed", timer_speed, 0, 60);
			}

			with (pippins_marker) {
				with (instance_create_depth(x + sprite_get_width(sprite_index) + 20, (y + sprite_get_height(sprite_index)) - 8, depth, obj_marker_fancy)) {
					sprite_index = spr_mike_smoke;
					image_xscale = 1.5;
					image_yscale = 1.5;
					image_blend = #F2F2F2;
					anchor_x = x;
					sound = snd_play(choose(punch_ish_1, snd_punchmed, snd_queen_punched_lower), 0.65, 0.75 + random(0.5));
					timer = audio_sound_length(sound);
					volume = 0.65;
					brawl_radius = 48;
					vfx_timer = 0;

					step_func = function() {
						timer--;
						vfx_timer++;
						x = anchor_x - (sin(vfx_timer * 0.01) * brawl_radius);

						if ((vfx_timer % 2) == 0 && irandom(2) && volume > 0) {
							var _vfxangle = -45 + irandom(225);
							var _vfxdistance = 30 + random(50);

							with (instance_create_depth(x + lengthdir_x(_vfxdistance, _vfxangle), y + lengthdir_y(_vfxdistance, _vfxangle), depth - 1, obj_marker)) {
								sprite_index = spr_plat_vfx_star;
								image_speed = 0;
								direction = _vfxangle + irandom_range(-10, 10);
								speed = 6;
								gravity_direction = 270;
								gravity = 0.5;

								if (irandom(1)) {
									image_xscale = 0.75;
									image_yscale = 0.75;
								}

								time = 6 + irandom(6);
								scr_script_delayed(scr_lerpvar, 3, "image_xscale", image_xscale, 0.25, time - 3);
								scr_script_delayed(scr_lerpvar, 3, "image_yscale", image_yscale, 0.25, time - 3);
								scr_doom(id, time);
							}
						}

						if (!timer) {
							sound = snd_play(choose(punch_ish_1, snd_queen_punched_lower), volume, 0.5 + random(0.75));
							timer = audio_sound_length(sound) * 3;
						}
					};
				}
			}

			talked = -1;
			scr_var_delay("talked", 1, 60);
		});
		msgset_add_func(function() {
			with (ball_marker)
				scr_lerpvar("x", x, x + 380, 120);

			talked = -1;
			scr_var_delay("talked", 1, 140);
		});
		msgset_add_func(function() {
			snd_play(snd_swallow);

			with (obj_marker_fancy) {
				if (sprite_index == spr_mike_smoke) {
					volume = 0.25;

					with (other.trashy_marker) {
						x = other.x + 72;
						visible = true;
						image_xscale *= -1;
						x -= 144;
						depth = other.depth - 1;
					}
				}
			}

			talked = -1;
			scr_var_delay("talked", 1, 20);
		});
		msgset_add(s_post_6, function() {
			return trashy_marker.x + 72;
		}, function() {
			return trashy_marker.y - 10;
		}, 13, 50);
		msgset_add_func(function() {
			with (obj_marker_fancy) {
				if (sprite_index == spr_mike_smoke) {
					depth = obj_heroralsei.depth + 2;
					scr_lerpvar("brawl_radius", brawl_radius, 0, 100);
					scr_lerpvar("anchor_x", anchor_x, anchor_x - 40, 100);
				}
			}

			with (trashy_marker) {
				depth = obj_heroralsei.depth + 0.1;
				scr_lerpvar("x", x, x - 360, 80);
			}

			talked = -1;
			scr_var_delay("talked", 1, 100);
		});
		msgset_add_func(function() {
			with (obj_marker_fancy) {
				if (sprite_index == spr_mike_smoke) {
					snd_play(snd_jump);
					other.jongler_marker.image_xscale *= -1;
					other.jongler_marker.x = x + 62;
					other.pluey_marker.x = x - 44;
					other.pippins_marker.x = x - 35;
					other.pippins_marker.y += 30;
					other.pippins_marker.visible = true;
					other.jongler_marker.visible = true;
					other.pluey_marker.visible = true;

					with (other.pippins_marker) {
						sprite_index = spr_pippins_scuffled;
						image_index = 0;
						image_speed = 0;
					}

					with (other.jongler_marker)
						scr_lerpvar("x", x, x - 60, 12, 1, "out");

					with (other.pluey_marker)
						scr_lerpvar("x", x, x + 60, 12, 1, "out");

					volume = 0;
					scr_lerpvar("image_alpha", 1, 0, 30);
					scr_doom(id, 30);
				}
			}

			talked = -1;
			scr_var_delay("talked", 1, 32);
		});
		msgset_add(s_post_7, function() {
			return jongler_marker.x - 32;
		}, function() {
			return jongler_marker.y;
		}, 13, 50);
		msgset_add_func(function() {
			snd_play(snd_swing);

			with (pippins_marker)
				image_index = 3;

			with (pluey_marker) {
				image_xscale *= -1;
				x += 124;
			}

			with (lanino_marker) {
				depth = other.pippins_marker.depth + 2;
				scr_lerpvar("x", x, x - 200, 6);
				scr_script_repeat(function() {
					scr_afterimagefast();
				}, 6, 1);
			}

			with (elnina_marker) {
				depth = other.pippins_marker.depth;
				scr_lerpvar("x", x, x - 200, 6);
				scr_script_repeat(function() {
					scr_afterimagefast();
				}, 6, 1);
			}

			talked = -1;
			scr_var_delay("talked", 1, 8);
		});
		msgset_add(s_post_8, function() {
			return lanino_marker.x - 10;
		}, function() {
			return lanino_marker.y + 32;
		}, 10, 50);
		msgset_add(s_post_9, function() {
			return elnina_marker.x - 10;
		}, function() {
			return elnina_marker.y + 32;
		}, 10, 50);
		msgset_add(s_post_10, function() {
			return pippins_marker.x + 36;
		}, function() {
			return pippins_marker.y + 20;
		}, 13, 50, function() {
			with (pippins_marker) {
				image_index = 2;
				scr_shakeobj();
			}
		});
		msgset_add_func(function() {
			with (lanino_marker) {
				sprite_index = spr_lanino_cool;
				image_speed = 0;
			}

			with (elnina_marker) {
				sprite_index = spr_elnina_cool;
				image_speed = 0;
			}

			msgset(0, s_post_11);
			scr_enemyblcon(lanino_marker.x - 10, lanino_marker.y + 32, 10);
			scr_enemyblcon(elnina_marker.x - 10, elnina_marker.y + 32, 10);
		});
		msgset_add_func(function() {
			snd_play(snd_weaponpull);

			with (lanino_marker) {
				alpha = 1;
				scr_lerpvar("image_index", 0, 3, 6);
				scr_lerpvar("alpha", 1, 0, 9);
			}

			with (elnina_marker) {
				alpha = 1;
				scr_lerpvar("image_index", 0, 3, 6);
				scr_lerpvar("alpha", 1, 0, 9);
			}

			talked = -1;
			scr_var_delay("talked", 1, 15);
		});
		msgset_add_func(function() {
			msgset(0, s_post_11b);
			scr_enemyblcon(lanino_marker.x - 10, lanino_marker.y + 32, 10);
			scr_enemyblcon(elnina_marker.x - 10, elnina_marker.y + 32, 10);
		});
		msgset_add_func(function() {
			with (rouxls_marker) {
				depth = other.pippins_marker.depth + 1;
				scr_lerpvar("x", x, x - 160, 90);
			}

			talked = -1;
			scr_var_delay("talked", 1, 45);
		});
		msgset_add_func(function() {
			with (pippins_marker)
				image_index = 3;

			lanino_marker.sprite_index = spr_lanino_cool_lookright;
			elnina_marker.sprite_index = spr_elnina_cool_lookright;
			lanino_marker.image_index = 0;
			elnina_marker.image_index = 0;
			talked = -1;
			scr_var_delay("talked", 1, 45);
		});
		msgset_add(s_post_12, function() {
			return rouxls_marker.x + 10;
		}, function() {
			return rouxls_marker.y + 24;
		}, 10, 50, function() {
			with (rouxls_marker) {
				sprite_index = spr_rouxls_handposes;
				image_speed = 0.16666666666666666;
				scr_var_delay("image_speed", 0, 36);
			}

			talked = -1;
			scr_var_delay("talked", 1, 60);
		});
		msgset_add_func(function() {
			with (rouxls_marker)
				image_speed = 0;

			talked = -1;
			scr_var_delay("talked", 1, 60);
		});
		msgset_add(s_post_13, function() {
			return pippins_marker.x + 36;
		}, function() {
			return pippins_marker.y + 20;
		}, 13, 50, function() {
			with (pippins_marker)
				scr_shakeobj();
		});
		msgset_add_func(function() {
			lanino_marker.image_index = 1;
			elnina_marker.image_index = 1;

			with (pippins_marker)
				image_index = 1;

			msgset(0, s_post_14);
			scr_enemyblcon(lanino_marker.x - 10, lanino_marker.y + 32, 10);
			msgset(0, s_post_15);
			scr_enemyblcon(elnina_marker.x - 10, elnina_marker.y + 32, 10);
			msgset(0, s_post_16);
			scr_enemyblcon(jongler_marker.x - 32, jongler_marker.y + 20, 13);
			msgset(0, s_post_17);
			scr_enemyblcon(pluey_marker.x - 52, pluey_marker.y, 13);

			with (obj_writer)
				clear_all_writers = true;
		});
		msgset_add_func(function() {
			with (jongler_marker)
				scr_lerpvar("x", x, x + 640, 60);

			with (pippins_marker)
				scr_lerpvar("x", x, x + 640, 60);

			with (pluey_marker)
				scr_lerpvar("x", x, x + 640, 60);

			with (lanino_marker)
				scr_lerpvar("x", x, x + 640, 60);

			with (elnina_marker)
				scr_lerpvar("x", x, x + 640, 60);

			talked = -1;
			scr_var_delay("talked", 1, 90);
		});
		msgset_add(s_post_18, function() {
			return rouxls_marker.x + 10;
		}, function() {
			return rouxls_marker.y + 24;
		}, 10, 50);
		msgset_add(s_post_19, function() {
			return rouxls_marker.x + 10;
		}, function() {
			return rouxls_marker.y + 24;
		}, 10, 50);
		msgset_add_func(function() {
			with (rouxls_marker)
				scr_lerpvar("x", x, x + 160, 90);

			talked = -1;
			scr_var_delay("talked", 1, 90);
		});
		msgset_add_func(function() {
			with (obj_marker_fancy)
				instance_destroy();

			with (obj_marker) {
				if (sprite_index != spr_blockguy_torso_left && sprite_index != spr_blockguy_torso_right && sprite_index != spr_npc_jackenstein_apron)
					instance_destroy();
			}

			global.flag[36] = 0;
			scr_wincombat();
		});
		cantalk = true;
		talked = 1;
		talktimer = 0;
		rtimer = 0;
	}

	if (fight_type == "over") {
		if (talked == 1 && cantalk)
			trashy_balloon_control();

		exit;
	}

	if (scr_isphase("enemytalk") && talked == 0) {
		scr_randomtarget();
		setbattlemsg = false;

		switch (turns % 3) {
			case 0:
				var _overhead = false;

				with (trashy_marker) {
					if (idlesprite == spr_npc_trashy_battle_trip)
						_overhead = true;
				}

				if (trashy_counter == 0) {
					msgset_add(s_trashy_1, (trashy_marker.x + 25) - (10 * _overhead), trashy_marker.y + 40, 10 + (_overhead * 3), 50);
					msgset_add(s_trashy_1b, trashy_marker.x + 25, trashy_marker.y + 40, 10, 50);
					msgset_add(s_trashy_1c, trashy_marker.x + 25, trashy_marker.y + 40, 10, 50);
				}

				if (trashy_counter == 1)
					msgset_add(s_trashy_2, (trashy_marker.x + 25) - (10 * _overhead), trashy_marker.y + 40, 10 + (_overhead * 3), 50);

				if (trashy_counter == 2) {
					msgset_add(s_trashy_3, (trashy_marker.x + 25) - (10 * _overhead), trashy_marker.y + 40, 10 + (_overhead * 3), 50);

					if (myattackchoice == 4) {
						msgset_add_func(function() {
							with (nubert_marker) {
								idlesprite = spr_npc_nubert_super_burrow;
								siner = 0;
								image_goal = 6;
								image_speed = 0;
							}
						});
					}
				}

				break;

			case 1:
				if (ball_counter == 0)
					msgset_add(s_ball_1, ball_marker.x - 55, ball_marker.y - 40, 10, 50);

				if (ball_counter == 1)
					msgset_add(s_ball_2, ball_marker.x - 55, ball_marker.y - 40, 10, 50);

				if (ball_counter == 2)
					msgset_add(s_ball_3, ball_marker.x - 55, ball_marker.y - 40, 10, 50);

				break;

			case 2:
				msgset_add_func(function() {
					with (nubert_marker) {
						idlesprite = spr_npc_nubert_super;
						image_speed = 0.16666666666666666;
						siner = 1;
					}
				});

				if (nubert_counter == 0)
					msgset_add(s_nubert_1, nubert_marker.x - 22, nubert_marker.y + 35, 10, 50);

				if (nubert_counter == 1)
					msgset_add(s_nubert_2, nubert_marker.x - 22, nubert_marker.y + 35, 10, 50);

				if (nubert_counter == 2)
					msgset_add(s_nubert_3, nubert_marker.x - 22, nubert_marker.y + 35, 10, 50);

				msgset_add_func(function() {
					with (nubert_marker) {
						idlesprite = spr_npc_nubert_super_burrow;
						siner = 0;
						image_goal = 6;
						image_speed = 0;
					}
				});
				break;
		}

		myattackpriority = 0;
		scr_attackpriority(myattackpriority - 1);

		if (!instance_exists(obj_darkener))
			instance_create(0, 0, obj_darkener);

		trashy_balloon();
	}

	if (talked == 1 && scr_isphase("enemytalk"))
		scr_blconskip_boss(15);

	if (global.mnfight == 1.5) {
		if (scr_attackpriority(myattackpriority)) {
			if (!instance_exists(obj_growtangle)) {
				with (instance_create((__view_get(e__VW.XView, 0) + 320) - 70, __view_get(e__VW.YView, 0) + 170 + 30, obj_growtangle)) {
					mask_index = mask_empty;
					keep = false;
					growth = 0;
					box_extra = other.box_extra;
					box_extra_counter = other.box_extra_counter;
					maxxscale = 1;
					maxyscale = 1;
					growscale = 1;

					box_function = function() {
						var surf = surface_create(150, 150 + box_extra);
						surface_set_target(surf);
						draw_clear_alpha(c_black, 0);
						d_line_width_color(0, 2, 150, 2, 4, 16777215, 16777215);
						d_line_width_color(2, 2, 2, (box_extra + 150) - 2, 4, 16777215, 16777215);
						d_line_width_color(0, (box_extra + 150) - 3, 150, (box_extra + 150) - 3, 4, 16777215, 16777215);
						d_line_width_color(147, 2, 147, (box_extra + 150) - 3, 4, 16777215, 16777215);
						spr_custom_box = sprite_create_from_surface(surf, 0, 0, 150, 150 + box_extra, false, false, 75, 75 + box_extra);
						surface_reset_target();
						surface_free(surf);
					};

					keep_function = function() {
						if (box_extra_counter == 0) {
							box_extra = scr_approach(box_extra, 0, 0.16);

							with (obj_trashy_trio)
								box_extra = scr_approach(box_extra, 0, 0.16);
						}

						if (i_ex(obj_heart)) {
							var _x = obj_heart.x + 10;
							var _y = obj_heart.y + 10;

							if (_x > (x + 62))
								obj_heart.x = (x + 75) - 13 - 10;

							if (_y > (y + 62))
								obj_heart.y = (y + 75) - 13 - 10;

							if (obj_heart.x < (x - 70))
								obj_heart.x = x - 70;

							if (obj_heart.y < (y - ((box_extra + 75) - 5)))
								obj_heart.y = y - ((box_extra + 75) - 5);
						}
					};

					draw_function = function() {
						var _scale = sizer * growscale;
						draw_sprite_ext(spr_battlebg_stretch, 1, x + lengthdir_x(box_extra * 0.5 * _scale, image_angle + 90), y + lengthdir_y(box_extra * 0.5 * _scale, image_angle + 90), 2 * _scale, (2 * _scale) + ((box_extra / 150) * 2 * _scale), image_angle, image_blend, image_alpha);

						if (growcon != 2) {
							draw_sprite_ext(spr_custom_box, 0, x, y, _scale, _scale, image_angle, image_blend, image_alpha);
						} else {
							d_line_width_color(x - 75, (y + 75) - 1, x + 75, (y + 75) - 1, 4, image_blend, image_blend);
							d_line_width_color((x - 75) + 2, (y + 75) - 2, (x - 75) + 2, (y - box_extra - 75) + 2, 4, image_blend, image_blend);
							d_line_width_color(x - 75, (y - box_extra - 75) + 2, x + 75, (y - box_extra - 75) + 2, 4, image_blend, image_blend);
							d_line_width_color((x + 75) - 2, (y + 75) - 2, (x + 75) - 2, (y - box_extra - 75) + 2, 4, image_blend, image_blend);
						}
					};

					close_function = function() {
						if (sprite_exists(spr_custom_box))
							sprite_delete(spr_custom_box);

						box_function();
					};
				}
			}

			box_extra_counter = 0;

			if (!instance_exists(obj_moveheart))
				scr_moveheart();

			global.mnfight = 2;
			scr_turntimer(90);
		}
	}

	if (scr_isphase("bullets") && attacked == 0) {
		rtimer++;

		if (rtimer == 12) {
			global.typer = 6;
			global.fc = 0;

			if (myattackchoice == 0) {
				global.monsterattackname[myself] = "TrashyRush";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 642;
				scr_turntimer(200);
			}

			if (myattackchoice == 1) {
				global.monsterattackname[myself] = "BallToss";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 643;
				scr_turntimer(200);
			}

			if (myattackchoice == 2) {
				global.monsterattackname[myself] = "NubertSpear";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 644;
				scr_turntimer(800);
			}

			if (myattackchoice == 3) {
				global.monsterattackname[myself] = "TrashyBeam";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 645;
				scr_turntimer(150);
			}

			if (myattackchoice == 4) {
				global.monsterattackname[myself] = "TrashyBeam?";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 646;
				scr_turntimer(300);
			}

			attacked = 1;

			if (global.mercymod[myself] >= 99) {
				with (obj_battlecontroller)
					noreturn = true;
			}
		}
	}
}

if (global.myfight == 3) {
	xx = __view_get(e__VW.XView, 0);
	yy = __view_get(e__VW.YView, 0);

	if (acting == 1 && actcon == 0) {
		acting = 1.1;
		msgset(0, stringsetloc("* TRASHY TRIO - Trashy wants popularity!/", "obj_trashy_trio_slash_Step_0_gml_296_0"));
		msgset(1, stringsetloc("* Ball wants to show its growth./", "obj_trashy_trio_slash_Step_0_gml_297_0"));
		msgset(2, stringsetloc("* Nubert wants to test his limits./%", "obj_trashy_trio_slash_Step_0_gml_298_0"));
		scr_battletext_default();
	}

	if (acting == 2 && actcon == 0) {
		acting = 1.1;
		instance_create(x, y, obj_trashy_broom);
		scr_battle_sprite_actflash("kris");
		scr_battle_sprite_actflash("ralsei");
		snd_play(snd_boost);
		msgset(0, s_cleanup);
		scr_battletext_default();
	}

	if (acting == 3 && actcon == 0) {
		acting = 1.1;
		instance_create_depth(x, y, 0, obj_trashy_hoop);
		scr_battle_sprite_actflash("kris");
		scr_battle_sprite_actflash("ralsei");
		snd_play(snd_boost);
		msgset(0, s_layup);
		scr_battletext_default();
	}

	if (acting == 4 && actcon == 0) {
		acting = 1.1;
		box_extra = 100;
		box_extra_counter = 1;
		snd_play(snd_boost);
		scr_battle_sprite_actflash("kris");
		msgset(0, s_moveup);
		scr_battletext_default();
	}

	if (acting == 5 && actcon == 0) {
		acting = 1.1;
		msgset_add(s_post_1, x - 20, y - 20, 10, 50);
		msgset_add(s_post_2, x - 20, y - 20, 10, 50);
		msgset_add(s_post_3, x - 20, y - 20, 10, 50);
		msgset_add(s_post_4, x - 20, y - 20, 10, 50);
		msgset_add(s_post_5, x - 20, y - 20, 10, 50);
		msgset_add(s_post_6, x - 20, y - 20, 10, 50);
		msgset_add(s_post_7, x - 20, y - 20, 10, 50);
		msgset_add(s_post_8, x - 20, y - 20, 10, 50);
		msgset_add(s_post_9, x - 20, y - 20, 10, 50);
		msgset_add(s_post_10, x - 20, y - 20, 10, 50);
		msgset_add(s_post_11, x - 20, y - 20, 10, 50);
		msgset_add(s_post_12, x - 20, y - 20, 10, 50);
		msgset_add(s_post_13, x - 20, y - 20, 10, 50);
		msgset_add(s_post_14, x - 20, y - 20, 10, 50);
		msgset_add(s_post_15, x - 20, y - 20, 10, 50);
		msgset_add(s_post_16, x - 20, y - 20, 10, 50);
		msgset_add(s_post_17, x - 20, y - 20, 10, 50);
		msgset_add(s_post_18, x - 20, y - 20, 10, 50);
		msgset_add(s_post_19, x - 20, y - 20, 10, 50);
		trashy_balloon();
	}

	if ((acting == 2.2 || acting == 1.1) && actcon == 0) {
		if (talked != -1)
			trashy_balloon_control();
	}

	if (acting == 1.1 && actcon == 0 && !i_ex(obj_writer)) {
		msgset_add_func(function() {
			actcon = 1;
			talked = 0;
		});
	}

	if (actingsus == 1 && actconsus == 1) {
		if (simultotal == 1) {
			with (scr_mercyadd(myself, min(5, 99 - global.mercymod[myself]))) {
				x += 40;
				y -= 20;
				ystart = x;
				ystart = y;
			}

			msgset(0, choose(s_sim_sus_1, s_sim_sus_2, s_sim_sus_3));
			scr_battletext_default();
			actconsus = 20;
		} else {
			with (scr_mercyadd(myself, min(8, 99 - global.mercymod[myself]))) {
				x += 40;
				y -= 20;
				ystart = x;
				ystart = y;
			}

			msgset(0, choose(s_sim_sus_1, s_sim_sus_2, s_sim_sus_3));
			scr_simultext("susie");

			if (simulordersus == 0)
				actconsus = 20;
			else
				actconsus = 0;
		}
	}

	if (actingral == 1 && actconral == 1) {
		if (simultotal == 1) {
			with (scr_mercyadd(myself, min(5, 99 - global.mercymod[myself]))) {
				x += 40;
				y -= 20;
				ystart = x;
				ystart = y;
			}

			msgset(0, choose(s_sim_ral_1, s_sim_ral_2, s_sim_ral_3));
			scr_battletext_default();
			actconral = 20;
		} else {
			msgset(0, choose(s_sim_ral_1, s_sim_ral_2, s_sim_ral_3));
			scr_simultext("ralsei");

			if (simulorderral == 0)
				actconral = 20;
			else
				actconral = 0;
		}
	}

	if (actcon == 20 || actconsus == 20 || actconral == 20) {
		if (scr_terminate_writer()) {
			actconsus = -1;
			actconral = -1;
			actcon = 1;
		}
	}

	if (actcon == 1 && !instance_exists(obj_writer))
		scr_nextact();
}

if (state == 3)
	scr_enemy_hurt();
