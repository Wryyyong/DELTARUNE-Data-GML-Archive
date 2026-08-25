if (global.pause_plat)
	exit;

event_inherited();
contimer++;
subcontimer++;
var __IDLE = 0;
var __BULLETS = 1;
var __JARONA = 2;
var __FINALJARONA = 3;
var __ACTING = 4;
var __FLATTER = 5;
var __INTRO = 6;

if (i_ex(obj_plat_player)) {
	if (con != 4) {
		if (con == 5)
			depth = obj_plat_player.depth + 50;
		else if (qte_prompt_state < 2)
			depth = obj_plat_player.depth - 50;
	}
}

if (con == __INTRO) {
	if (contimer == 1) {
		x += 400;
		sprite_index = spr_omegaflowery_pose;
	}

	x = scr_approach(x, xstart, 4);

	if (contimer == 80)
		snd_play_flowery(660);

	if (x == xstart) {
		con = __IDLE;
		contimer = 1;
	}
}

if (con == __IDLE) {
	if (contimer == 25) {
		if (only_jarona) {
			switch_con(__JARONA);
		} else {
			switch_con((nextcon % 2) + 1);
			nextcon++;
		}
	}
} else if (con == __JARONA) {
	if (subcon == 0) {
		if (subcontimer == 20) {
			snd_play_flowery(614);
			jarona_repeat = 0;
			jarona_repeat_target = 4;
			attack_speed = 24;
			sprite_index = spr_omegaflowery_powerup;

			if (only_jarona) {
				attack_speed = 20;
				jarona_repeat_target = 8;
			}
		}

		if (subcontimer == 1) {
			chargesnd = snd_loop(snd_chargeshot_charge);
			snd_pitch(chargesnd, 0.5);
			snd_pitch_time(chargesnd, 1.5, 60);
			snd_volume(chargesnd, 0.2, 0);
			snd_volume(chargesnd, 0.7, 60);
		}

		if (subcontimer >= 1 && (subcontimer % 4) == 0 && subcontimer <= 80) {
			if (subcontimer <= 60)
				make_bwoosh(make_color_hsv(((1 + ((subcontimer / 4) % 6)) / 7) * 255, 255, 255), 20, 249, true);

			var _col = make_color_hsv(((hsvslider / 14) * 255) % 255, 255, 255);
			var _afim = scr_afterimage_monochrome(_col, true);
			var amp = (subcontimer + 10) / 90;

			with (_afim) {
				scr_lerpvar("x", x, x - (sprite_width * (1 + amp) * 0.2), 4);
				scr_lerpvar("y", y, y - (sprite_height * (1 + amp) * 0.2), 4);
				scr_lerpvar("image_xscale", image_xscale, image_xscale * (1 + amp), 4);
				scr_lerpvar("image_yscale", image_yscale, image_yscale * (1 + amp), 4);
			}

			_afim.depth = depth + 100;
			_afim.fadespeed = 0.1;
			_afim.image_alpha = 0.6;
		}

		shake = subcontimer / 20;

		if (subcontimer >= 80) {
			switch_subcon(1);
			snd_stop(chargesnd);
		}
	} else if (subcon == 1) {
		if (subcontimer == 1)
			waittime = 1;

		if (nextcon >= 4) {
			jarona_repeat_target = 6;
			is_final_jarona = jarona_repeat == 5;
		}

		if (only_jarona)
			is_final_jarona = jarona_repeat == (jarona_repeat_target - 1);

		if (global.hp[global.char[0]] < 2)
			is_final_jarona = true;

		if (subcontimer == waittime) {
			if (is_final_jarona) {
				with (obj_plat_player)
					act_enabled = false;

				attack_speed = 18;
			}

			sprite_index = spr_omegaflowery_powerup;
			var ronas = [[12, round(9)], [150, round(9)], [753, round(9)], [68, round(9)]];
			var thisrona = irandom(array_length(ronas) - 1);
			snd_play_flowery(ronas[thisrona][0]);
			ronawait = ronas[thisrona][1];
			make_bwoosh(make_color_hsv((random_range(1, 7) / 7) * 255, 255, 255), ronawait, 249, true);
		}

		if (subcontimer == (waittime + ronawait)) {
			sprite_index = spr_omegaflowery_jarona;
			switch_subcon(2);
			jarona_repeat++;
			var lowtime = 8;
			var hightime = 24;
			waittime = irandom_range(lowtime, hightime);
			snd_play(snd_punchheavythunder);
			snd_play(snd_punchheavythunder, 0.5, 0.7);
			make_bwoosh(make_color_hsv((random_range(1, 7) / 7) * 255, 255, 255), 30, 440);
			make_bwoosh(make_color_hsv((random_range(1, 7) / 7) * 255, 255, 255), 40, 330);
			make_bwoosh(make_color_hsv((random_range(1, 7) / 7) * 255, 255, 255), 50, 220);
		}
	} else if (subcon == 2) {
		if (subcontimer == 1) {
			flash_hurt(16711680);
			memory = choose(0, 1);

			if (is_final_jarona)
				memory = 2;

			dashbullet = instance_create(x, y, obj_plat_bulletred);
			dashbullet.damage = 60 + global.battledf[0];
			var ddamage = (global.hp[global.char[0]] - 1) + global.battledf[0];
			dashbullet.damage = min(floor(global.hp[global.char[0]] * 0.4) + global.battledf[0], ddamage, dashbullet.damage);

			if (dashbullet.damage < (10 + global.battledf[0]))
				dashbullet.damage = ddamage;

			dashbullet.image_yscale = 100;
			dashbullet.image_alpha = 0;
		}

		with (dashbullet)
			x = other.x + 80;

		var ylerp = 20 - ceil(0.5 * attack_speed);
		hspeed = max(-30, (-14 + (1.2 * attack_speed)) - ((0.3 * attack_speed * subcontimer) / ylerp));
		var ylerpease = ease_inout_sine(min((subcontimer * 0.5) / ylerp, 1), 0, 1, 1);

		if (memory == 0)
			y = lerp(ystart, ystart - 20, ylerpease);

		if (memory == 1)
			y = lerp(ystart, ystart + 80, ylerpease);

		if (memory == 2)
			y = lerp(ystart, obj_plat_player.y - 20, ylerpease * 0.5);

		if ((subcontimer % 2) == 0 && hspeed < 0) {
			explosions_particle_system.x = x + random_range(20, 40);
			explosions_particle_system.y = y + 60 + random_range(-20, 20);
			explosions_struct.custom_data = 0;
			explosions_struct.image_xscale = lerp(0.25, 1, (x - other.x) / 160);
			explosions_struct.image_yscale = explosions_struct.image_xscale;
			explosions_struct.sprite_index = choose(spr_omegaflowery_explosion_a, spr_omegaflowery_explosion_b, spr_omegaflowery_explosion_c);
			explosions_particle_system.emit(explosions_struct);

			repeat (2) {
				explosions_particle_system.x = x + random_range(20, 160);
				explosions_particle_system.y = random_range(60, 360);
				explosions_struct.custom_data = choose(3, 5);
				explosions_struct.image_xscale = lerp(0.25, 1, (explosions_particle_system.x - x) / 160);
				explosions_struct.image_yscale = explosions_struct.image_xscale;
				explosions_struct.sprite_index = choose(spr_omegaflowery_explosion_a, spr_omegaflowery_explosion_b, spr_omegaflowery_explosion_c);
				explosions_particle_system.emit(explosions_struct);
			}

			if ((subcontimer % 4) == 0) {
				snd_stop(snd_explosion);
				snd_play(snd_explosion, 0.3, 2);
			}
		}

		if (x < (camerax() - 120)) {
			if (jarona_repeat < jarona_repeat_target)
				jarona_repeat--;

			sprite_index = spr_omegaflowery_idle;
			x = camerax() + 640 + 120;
			switch_subcon(9);
			hspeed = 0;
			vspeed = 0;
		}

		if (is_final_jarona && place_meeting(x, y, obj_plat_player)) {
			if (instance_exists(dashbullet))
				instance_destroy(dashbullet);

			with (instance_create(0, 0, obj_marker)) {
				sprite_index = spr_pxwhite;
				image_xscale = 640;
				image_yscale = 480;
				snd_play(snd_explosion_mmx);
				image_alpha = 0.1;
				scr_lerpvar("image_alpha", 0.1, 0, 20);
				scr_doom(self, 10);
			}

			hspeed = 0;
			vspeed = 0;
			switch_con(3);
		}
	} else if (subcon == 9) {
		var time = ceil(24 - (0.5 * attack_speed));

		if (subcontimer == 1) {
			with (dashbullet)
				instance_destroy();

			scr_lerpvar("x", x, xstart, time);
			scr_lerpvar("y", y, ystart, time);
		}

		if (subcontimer == (time + 4)) {
			if (jarona_repeat >= jarona_repeat_target)
				switch_con(0);
			else
				switch_subcon(1);
		}
	}
} else if (con == __FINALJARONA) {
	sineramp = 0;

	if (qte_prompt_state < 2) {
		with (obj_plat_player) {
			sprite_index = spr_kris_plat_clash;
			attacking = true;
			image_index = 1;
			image_speed = 0.5;
			entity_gravity = 0;
			gravity = 0;
			animation_override = true;
			physics = 0;
			wallcollision = 0;
			hspeed = 0;
			vspeed = 0;
			grounded = 0;
			ground = -4;
			jumping = true;
			depth = other.depth - 1;
			other.x = x + 42;
			other.y = y - 82;
			shake = 1;
		}

		shake = 1;

		if ((contimer % 2) == 0) {
			thrash_slash_particle_system.x = x;
			thrash_slash_particle_system.y = y + 54;
			thrash_slash_particle_system.depth = depth + 60;
			thrash_slash_struct.image_angle = choose(5 + random(25), -5 - random(25));
			thrash_slash_particle_system.emit(thrash_slash_struct);
		}
	}

	if (subcon == 0) {
		if (subcontimer == 1) {
			snd_volume(global.batmusic[1], 0, 120);
			dronesnd = snd_loop(snd_flowery_clash_cymbal);
			snd_volume(dronesnd, 0.6, 1);

			with (obj_parallax_cliffs)
				sun_colour = 0;

			with (obj_plat_playerheart)
				visible = false;

			with (obj_darkcontroller)
				charcon = 0;

			sprite_index = spr_omegaflowery_clash;

			with (obj_plat_player) {
				depth -= 200000;
				autodepth = false;
				x += 60;
			}

			depth -= 200000;
			zoomer = instance_create(camerax(), cameray(), obj_screen_zoom);
			zoomer.x = 0;
			zoomer.y = -200;
			zoomer.image_xscale = 1.5;
			zoomer.image_yscale = 1.5;
			zoomer.depth = 0;
		}

		obj_plat_player.y = obj_plat_player.ystart + 80;

		if (subcontimer == 50)
			switch_subcon(1);
	} else if (subcon == 1) {
		if (subcontimer == 1 || subcontimer == 31 || subcontimer == 51) {
			scr_lerpvar("final_jarona_ghost_state", final_jarona_ghost_state, final_jarona_ghost_state + 1, 10, 1, "out");

			with (obj_plat_player)
				scr_lerpvar("x", x, x - (10 * (other.final_jarona_ghost_state + 1)), 10, 1, "out");

			with (instance_create(0, 0, obj_marker)) {
				sprite_index = spr_pxwhite;
				image_xscale = 640;
				image_yscale = 480;
				snd_play(snd_explosion_mmx);
				image_alpha = 0.1;
				scr_lerpvar("image_alpha", 0.1, 0, 20);
				scr_doom(self, 10);
			}
		}

		obj_plat_player.y = obj_plat_player.ystart + 80;

		if (subcontimer == 131) {
			snd_free(global.currentsong[0]);
			qte_prompt_state = 1;
		}
	} else if (subcon == 2) {
		if (subcontimer == 1) {
			snd_stop(dronesnd);
			mus_volume(global.currentsong[1], 0, 1);
			snd_free(global.currentsong[0]);
			mus_volume(global.batmusic[1], 0, 1);
			snd_free(global.batmusic[0]);
			overlay = instance_create(0, 0, obj_marker);

			with (overlay) {
				sprite_index = spr_pxwhite;
				image_xscale = 640;
				image_yscale = 480;
				image_alpha = 1;
				scr_lerpvar("image_alpha", 3, 0, 6);
			}

			sprite_index = spr_omegaflowery_hurt;

			with (obj_plat_player) {
				with (instance_create(x + 60, y - 20, obj_marker)) {
					depth = -2;
					sprite_index = spr_kris_plat_slash_ground_foreground;
					image_index = 1;
					image_speed = 0;
					image_blend = c_black;
					scr_lerpvar("image_index", 1, 3, 6);
					scr_doom(id, 4);
					scr_darksize();
				}
			}

			with (obj_fx_speedlines)
				instance_destroy();

			with (obj_dw_flowerydash)
				dashspeed = 0;

			snd_play(snd_criticalswing);
			snd_play(snd_cymbal_reverse_short, 1, 1);
		}

		if (subcontimer == 7) {
			do_hit_event();
			scr_lerpvar("final_jarona_ghost_state", final_jarona_ghost_state, 0, 10);
			scr_lerpvar("hspeed", 10, 0, 50);

			with (obj_plat_player) {
				scr_afterimage_grow();
				sprite_index = spr_kris_plat_slash_air;
				autodepth = false;
				physics = false;
				wallcollision = false;
				animation_override = true;
				image_index = 2;
				scr_lerpvar("image_index", 2, 4, 100);
				autodepth = false;
				depth = other.depth - 10000;
				scr_lerpvar("x", x, x + 80, 20, 3, "out");

				for (var i = 1; i < 2; i++) {
					var ai = instance_create_depth(mean(x, other.x), mean(y, other.y), 100000, obj_afterimage_screen);

					with (ai) {
						xscale = 1;
						yscale = 1;
						alpha = 0.3;
						xrate = 0.03 * i;
						yrate = 0.03 * i;
						faderate = 0.025;
					}
				}
			}

			scr_plat_vfx(3359);
			var _pull_a = audio_sound_set_track_position(snd_play(snd_weaponpull, 1, 2), 0.06);
			var _pull_b = audio_sound_set_track_position(snd_play(snd_weaponpull, 1, 0.8), 0.06);

			with (instance_create(0, 0, obj_marker)) {
				sprite_index = spr_pxwhite;
				image_xscale = 640;
				image_yscale = 480;
				image_alpha = 0.8;
				scr_lerpvar("image_alpha", 0.8, 0, 20);
				scr_doom(self, 10);
			}
		}

		obj_plat_player.y = obj_plat_player.ystart + 80;

		if (subcontimer >= 36)
			obj_plat_player.y += 10;

		with (obj_plat_player)
			afterimagetimer = 999;

		if (subcontimer == 36) {
			obj_plat_player.sprite_index = spr_kris_plat_land;
			scr_fadeout(50).image_blend = c_white;

			with (obj_border_controller)
				add_overlay_layer(16777215, 0, 1, 50);
		}

		if (subcontimer == 110) {
			with (scr_fadeout(50)) {
				image_blend = c_black;
				depth = -1;
			}

			with (obj_border_controller)
				add_overlay_layer(0, 0, 1, 50);
		}

		if (subcontimer == 160) {
			global.start_in_platmode = 0;
			global.start_in_dashmode = 0;
			global.interact = 0;
			global.plot = 499;
			global.flag[1852] = 2;
			scr_setparty(1, 1);
			room_goto(room_dw_post_flowery_battle);
		}
	} else if (subcon == 3) {
		if (subcontimer == 1) {
			snd_stop(dronesnd);
			mus_volume(global.currentsong[1], 0, 1);
			snd_free(global.currentsong[0]);
			mus_volume(global.batmusic[1], 0, 1);
			snd_free(global.batmusic[0]);
			scr_lerpvar("hspeed", 8, 0, 40, 3, "out");

			with (obj_plat_player) {
				sprite_index = spr_kris_plat_slash_air;
				image_index = 7;
				image_speed = 0;
				autodepth = false;
				physics = false;
				wallcollision = false;
				animation_override = true;
				depth = other.depth + 1000;
				scr_lerpvar("x", x, x - 70, 140, 3, "out");

				for (var i = 1; i < 2; i++) {
					var ai = instance_create_depth(mean(x, other.x), mean(y, other.y), 100000, obj_afterimage_screen);

					with (ai) {
						xscale = 1;
						yscale = 1;
						alpha = 0.3;
						xrate = 0.03 * i;
						yrate = 0.03 * i;
						faderate = 0.025;
					}
				}
			}

			sprite_index = spr_omegaflowery_pose;
			image_speed = 0.25;
			scr_lerpvar("ghost_offset_x", ghost_offset_x, ghost_offset_y + 160, 30, 1, "out");
			scr_afterimage_grow();
			snd_play(snd_explosion_mmx3, 1 - (0.01 * subcontimer), 1.3);
			snd_play(snd_ultraswing);

			with (obj_fx_speedlines)
				instance_destroy();

			with (obj_dw_flowerydash)
				dashspeed = 0;
		}

		if (subcontimer == 42) {
			sprite_index = spr_omegaflowery_windup;
			scr_lerpvar("image_speed", 0.25, 0.5, 30);
		}

		if (subcontimer == 36) {
			obj_plat_player.sprite_index = spr_kris_plat_land;
			snd_play(snd_cymbal_reverse_short);
		}

		if (subcontimer == 82) {
			scr_fadeout(25).image_blend = c_white;

			with (obj_border_controller)
				add_overlay_layer(16777215, 0, 1, 25);
		}

		if (subcontimer >= 76) {
			if (subcontimer == 76)
				hspeed = -3;

			hspeed -= 0.1;
			y += 0.2;
		}

		if (subcontimer >= 86) {
			var timerdifference = subcontimer - 85;
			ghost_aqua_offset -= (timerdifference * 0.225);
			ghost_orange_offset -= (timerdifference * 0.2);
		}

		if (subcontimer >= 92) {
			var timerdifference = subcontimer - 91;
			ghost_seth_offset -= (timerdifference * 0.15);
		}

		if (subcontimer >= 97) {
			var timerdifference = subcontimer - 96;
			ghost_yellow_offset -= (timerdifference * 0.12);
			ghost_blue_offset -= (timerdifference * 0.12);
		}

		if (subcontimer >= 105) {
			var timerdifference = subcontimer - 104;
			ghost_green_offset -= (timerdifference * 0.08);
		}

		if (subcontimer == 72)
			sprite_index = spr_omegaflowery_deflect;

		if (subcontimer == 82) {
			sprite_index = spr_omegaflowery_punch;
			snd_play(snd_ultraswing);
			y += 20;
			ghost_offset_y -= 20;
		}

		obj_plat_player.y = obj_plat_player.ystart + 80;

		if (subcontimer >= 36)
			obj_plat_player.y += 10;

		with (obj_plat_player)
			afterimagetimer = 999;

		if (subcontimer == 150) {
			with (scr_fadeout(50)) {
				image_blend = c_black;
				depth = -1;
			}

			with (obj_border_controller)
				add_overlay_layer(0, 0, 1, 50);
		}

		if (subcontimer == 200) {
			global.start_in_platmode = 0;
			global.start_in_dashmode = 0;
			global.interact = 0;
			global.plot = 499;
			global.flag[1852] = 1;
			scr_setparty(1, 1);
			room_goto(room_dw_post_flowery_battle);
		}
	}
} else if (con == __ACTING) {
	if (subcon == 0) {
		if (subcontimer == 1) {
			clear_bullets();
			depth = obj_plat_playerheart.depth - 100;

			with (obj_lerpvar) {
				if (target == other)
					instance_destroy();
			}
		}

		x = lerp(x, xstart, clamp01(subcontimer / 20));
		y = lerp(y, ystart, clamp01(subcontimer / 20));
		heart_x = x + 30;
		heart_y = y + 60;

		if (subcontimer == 31) {
		}

		if (subcontimer >= 51 && button1_p() && flowerybubble != -4) {
		}
	} else if (subcon == 1) {
		if (subcontimer == 21) {
			snd_play(snd_bombfall, 1, 0.5);
			var phx = obj_plat_playerheart.x + 11;
			var phy = obj_plat_playerheart.y + 11;
			var dist = point_distance(heart_x, heart_y, phx, phy);
			var dir = point_direction(heart_x, heart_y, phx, phy);
			var i = 0.5 * dist;

			while (i < dist) {
				var hx = heart_x + lengthdir_x(i, dir);
				var hy = heart_y + lengthdir_y(i, dir);

				with (scr_afterimage_monochrome(65535, true)) {
					x = hx;
					y = hy;
					sprite_index = spr_omegaflowery_heart;
					image_xscale = 1;
					image_yscale = 1;
					fade_when_paused = true;
					image_alpha = lerp(0.8, 0, 1 - ((i / dist) * 0.5));
					fadeSpeed = 0.1;
					depth = other.depth + 1;
				}

				i += 24;
			}

			heart_x = phx;
			heart_y = phy;

			with (obj_plat_foreground_writer)
				draw_flowery_act = true;
		}

		if (subcontimer >= 51 && button1_p()) {
			with (obj_plat_player) {
				act_enabled = false;
				targetmode = false;
				hovered = false;
				blue_outline = false;
				heart.image_alpha = outline_alpha;
			}

			with (obj_plat_game)
				paused = false;

			with (flowerybubble)
				instance_destroy();

			global.interact = 1;
			switch_con(__FLATTER);
			snd_play(snd_select);
		}
	}
} else if (con == __FLATTER) {
	if (subcon == 0) {
		if (subcontimer == 1)
			bookcon = 1;

		booktimer++;

		if (booktimer == 24) {
		}

		if (bookcon == 0) {
			switch_con(0);
			global.interact = 0;
		}
	}
}

if (instance_exists(flowerybubble)) {
	flowerybubble.dropColor = merge_color(c_purple, c_black, 0.25);
	flowerybubble.textbubbleColor = merge_color(make_color_hsv(((hsvslider / 14) * 255) % 255, 255, 255), c_white, 0.75);
}

if (qte_prompt_state == 1) {
	qte_alpha = scr_approach(qte_alpha, 1, 0.1);

	if (qte_alpha == 1) {
		boltframe++;

		if (boltframe > 60 && boltframe < 110) {
			if (button1_p() || button2_p() || button3_p()) {
				qte_prompt_state = 2;
				switch_subcon(2);
			}
		} else if (boltframe >= 110) {
			qte_prompt_state = 3;
			switch_subcon(3);
		}
	}
}
