event_inherited();

if (!instance_exists(obj_plat_player)) {
	scr_flower_despwn();
	exit;
}

if (global.pause_plat) {
	scr_pause_alarms();
	exit;
}

if (!can_attack)
	exit;

if (expire_timer >= 5400) {
	instance_destroy();
	exit;
}

if (spawn_assist_enemies && hp < 15) {
	hp = 999;
	food_pattern = 3;
}

if (con < 120 && parallax_depth == 0 && collision_circle(x, y, 20 * abs(image_xscale), obj_plat_hbx, false, true)) {
	var cancel = false;

	with (obj_plat_hbx) {
		if (!hit_check(other.id))
			cancel = true;
	}

	if (!cancel) {
		if (con == 14 && contimer >= 61 && last_bounce_timer == 0) {
			hspeed = sign(x - obj_plat_player.x) * (abs(other.hspeed) + 12);
			vspeed -= 1;
			var ia = point_direction(0, 0, hspeed, vspeed);

			with (instance_create(x, y, obj_animation)) {
				sprite_index = spr_vfx_directional_hit;
				image_xscale = 2;
				image_yscale = 2;
				image_speed = 0.5;
				image_blend = c_red;
				depth = other.depth + 1;
				image_angle = ia;
			}

			scr_plat_hitstop_global(5);
			contact_damage = 0;
			scr_delay_var("contact_damage", 30, 30);

			if (contimer >= 65)
				contimer += 15;
		}

		if (counterattackcon == 3)
			counterattackcon = 4;

		var petalamount = 3;
		var can_hitfreeze = con < 110 || con == 150;

		if (con == 30) {
			hp -= 2;
			petalamount = 6;

			if (!spawn_assist_enemies) {
				shake = 12;
				snd_play(snd_punchheavythunder, 0.6, 1.3);
				flash_hurt();
			} else {
				shake = 4;
			}

			contimer += 5;
		} else {
			hp--;

			if (spawn_assist_enemies)
				hp -= 1;

			if (can_hitfreeze)
				shake = 4;

			if (con == 1 || con == 11)
				allocated_damage++;
		}

		if (can_hitfreeze)
			hit = 1;
		else
			hit = 0;

		with (obj_plat_hbx) {
			do_hbx_hit(-4, 0);

			with (other)
				spawn_hit_petals(petalamount, point_direction(other.x, other.y, x, y), 1);
		}

		with (instance_create_depth(x, y, depth - 1, obj_plat_vfx)) {
			sprite_index = spr_hit_vfx;
			image_speed = 1;
		}

		with (instance_create_depth(x, y, depth - 1, obj_plat_vfx)) {
			sprite_index = spr_smokepuff;
			image_speed = 2;
		}

		if (remaining_combo > 0) {
			remaining_combo--;
			flash_hurt();
			snd_play(snd_metalhit, 1, 2 - (remaining_combo / remaining_combo_max));

			if (remaining_combo == 0) {
				bounce_impact(175, true);

				with (obj_plat_enm_orange_miniboss) {
					if (id != other.id && remaining_combo > 0)
						scr_script_delayed(bounce_impact, 16, 85);
				}

				scr_plat_cool_zoom();
			}
		}

		hp = max(hp, 5);

		if (hp <= 0) {
			instance_destroy();
			exit;
		}
	}
}

if (hit > 0)
	exit;

if (shaketimer > 0) {
	shake = 5;
	shaketimer--;
	hspeed = 0;
	vspeed = 0;

	if (shaketimer <= 0)
		shake = 0;

	if ((shaketimer % 2) == 1)
		scr_plat_create_stunspark();

	exit;
} else {
	contimer += 1;
}

buff_timer++;
waittimer++;

if (shaketimer > 0)
	exit;

if (con == 100) {
	if (contimer == 1) {
		rotation_speed = 0;
		scr_shakeobj();
		rotation_speed_target = 0;
		_remy = y;
		scr_lerpvar("image_angle", image_angle, 180 + (90 * sign(image_xscale)), 8, 2, "inout");
	}

	if (contimer >= 12 && contimer <= 30) {
		image_index = scr_approach(image_index, 0, 0.25);
		y = lerp(_remy, ystart - 100, ease_inout_quart(clamp01((contimer - 12) / 18), 0, 1, 1));
	}

	if (contimer >= 30) {
		con = 101;
		contimer = 0;
		contact_damage = original_contact_damage;
	}
} else if (con == 101) {
	var TIME_ANTICIPATE = 35;
	var TIME_TELE = TIME_ANTICIPATE + 2;
	var TIME_DROP = TIME_TELE + 13;
	var TIME_LAND = TIME_DROP + 6;
	var TIME_TALK = TIME_LAND + 20;
	var TIME_RECOVER = TIME_LAND + 40;

	if (contimer < (TIME_ANTICIPATE - 8)) {
		hspeed += ((obj_plat_player.x - x) / 50);
		var _min = 180 + (60 * image_xscale);
		var _max = 180 + (120 * image_xscale);

		if (_max < _min) {
			var __ = _min;
			_min = _max;
			_max = __;
		}

		var target_angle = clamp((point_direction(x, y, obj_plat_player.x, obj_plat_player.y) - 90) + (90 * image_xscale), _min, _max);
		image_angle += (angle_difference(target_angle, image_angle) * 0.3);
	} else {
		hspeed *= 0.5;
	}

	if (contimer == (TIME_ANTICIPATE - 8)) {
		scr_lerpvar("x", x, x - lengthdir_x(20, image_angle), 5);
		scr_lerpvar("y", y, y - lengthdir_y(20, image_angle), 5);
		scr_lerpvar("image_index", 0, 4, 5);
	}

	hspeed = clamp(hspeed, -8 - (is_buffed * 2), 8 + (is_buffed * 2));

	if (contimer == TIME_TELE) {
		snd_play(snd_spearrise, 1, 1.3);
		_remx = x;
		_remy = y;

		with (instance_create(x, y, obj_marker)) {
			image_blend = c_orange;
			image_xscale = 80;
			image_yscale = 2;
			scr_lerpvar("x", x, x - 40, 16, 3, "inout");
			scr_lerpvar("image_alpha", 1, 0, 16, 3, "out");
			sprite_index = spr_whitegradientdown_center;
			image_angle = other.image_angle + 180;
			depth = 0;
			image_speed = 0;
			scr_doom(self, TIME_DROP - TIME_TELE);
		}

		with (instance_create(x, y, obj_marker)) {
			image_blend = c_orange;
			image_xscale = 80;
			image_yscale = 2;
			scr_lerpvar("x", x, x + 40, 16, 3, "inout");
			scr_lerpvar("image_alpha", 1, 0, 16, 3, "out");
			sprite_index = spr_whitegradientdown_center;
			image_angle = other.image_angle;
			depth = 0;
			image_speed = 0;
			scr_doom(self, TIME_DROP - TIME_TELE);
		}

		hspeed = 0;
	}

	if (contimer >= TIME_DROP && contimer <= TIME_LAND) {
		var t = ease_in_quint(clamp01((contimer - TIME_DROP) / (TIME_LAND - TIME_DROP)), 0, 1, 1);
		x = lerp(_remx, _remx + lengthdir_x((ystart + 166) - _remy, (image_angle + 90) - (90 * image_xscale)), t);
		y = lerp(_remy, ystart + 166, t);
	}

	if (contimer == TIME_LAND) {
		allocated_damage = 0;
		attack_counter = 1;
		snd_play(snd_explosion_mmx3);
		var i = 0;

		while (i < 1) {
			with (scr_afterimage_monochrome(4235519, 1)) {
				x = lerp(other.x, other._remx, i);
				y = lerp(other.y, other._remy, i);
				image_alpha = 0.5 - (0.45 * i);
			}

			i += 0.1;
		}

		scr_shakeobj();

		with (obj_plat_camera)
			shakey = 12;

		repeat (4) {
			with (instance_create(x, y, obj_animation)) {
				sprite_index = spr_plat_impact_splash;
				direction = random_range(45, 135);
				speed = random_range(3, 12);
				friction = 0.8;
				image_speed = 0.6;
				image_angle = direction;
				scr_darksize();
				image_blend = c_white;
			}
		}

		for (i = -1; i < 2; i += 2) {
			with (instance_create(x + (20 * i), y + 34, obj_animation)) {
				sprite_index = spr_plat_impact_shatter;
				image_speed = 0.3;
				hspeed = 6 * i;
				friction = 0.5;
				scr_darksize();
				image_xscale = i * 2;
			}

			var fist = instance_create(x, y + 34, obj_plat_bulletred);

			with (fist) {
				damage = 0;
				rudebuster_clearable = true;
				sprite_index = spr_forange_shockwave;
				image_xscale = 2 * i;
				image_yscale = 1;
				image_speed = 0.66;

				do_contact_kill = function() {
					scr_afterimagefast();
				};

				var targetyscale = 4;

				if (other.is_buffed) {
					scr_delay_var("damage", 35, 3);
					scr_lerpvar("hspeed", 1 * i, 20 * i, 80, 2, "in");
				} else {
					targetyscale = 2;
					scr_delay_var("damage", 25, 3);
					scr_lerpvar("hspeed", 2 * i, 15 * i, 50, 1, "in");
				}

				depth = other.depth - 1;
				scr_lerpvar("image_yscale", image_yscale, targetyscale, 15, 1, "out");
				scr_doom(self, 100);
			}
		}
	}

	if (contimer == (TIME_LAND + 4))
		contact_damage = 0;

	if (contimer == TIME_TALK) {
	}

	if (contimer >= (TIME_RECOVER - 20)) {
	}

	if (contimer == TIME_RECOVER) {
		con = -1;
		is_buffed = false;
		contimer = 0;
	}
} else if (con == 102) {
	if (contimer == 1) {
		contact_damage = original_contact_damage;
		create_telegraph_down();

		if (startxscale == -1)
			mus_fade(global.currentsong[1], 20);

		rotation_speed = 0;
		rotation_speed_target = 0;
		_remx = x;
		_remy = y;
		image_angle = -90 * startxscale;
		snd_play(snd_spearrise, 1, 1.3);
		image_index = 4;
	}

	var TIME_ANTICIPATE = 35;
	var TIME_DROP = TIME_ANTICIPATE + 13;
	var TIME_LAND = TIME_DROP + 12;
	var TIME_TALK = TIME_LAND + 20;
	var TIME_RECOVER = TIME_LAND + 40;

	if (contimer >= TIME_DROP && contimer <= TIME_LAND) {
		var t = ease_in_quint(clamp01((contimer - TIME_DROP) / (TIME_LAND - TIME_DROP)), 0, 1, 1);
		y = lerp(_remy, ystart + 166, t);
	}

	if (contimer == TIME_LAND) {
		if (startxscale == -1) {
			snd_free(global.currentsong[0]);
			scr_musicer("rudebuster_boss.ogg", undefined, undefined, undefined, 5);
		}

		allocated_damage = 0;
		attack_counter = 1;
		snd_play(snd_explosion_mmx3);
		var i = 0;

		while (i < 1) {
			with (scr_afterimage_monochrome(4235519, 1)) {
				x = lerp(other.x, other._remx, i);
				y = lerp(other.y, other._remy, i);
				image_alpha = 0.5 - (0.45 * i);
			}

			i += 0.1;
		}

		scr_shakeobj();

		with (obj_plat_camera)
			shakey = 12;

		repeat (4) {
			with (instance_create(x, y, obj_animation)) {
				sprite_index = spr_plat_impact_splash;
				direction = random_range(45, 135);
				speed = random_range(3, 12);
				friction = 0.8;
				image_speed = 0.6;
				image_angle = direction;
				scr_darksize();
				image_blend = c_white;
			}
		}

		for (i = -1; i < 2; i += 2) {
			with (instance_create(x + (20 * i), y + 34, obj_animation)) {
				sprite_index = spr_plat_impact_shatter;
				image_speed = 0.3;
				hspeed = 6 * i;
				friction = 0.5;
				scr_darksize();
				image_xscale = i * 2;
			}

			var fist = instance_create(x, y + 34, obj_plat_bulletred);

			with (fist) {
				sprite_index = spr_forange_shockwave;
				rudebuster_clearable = true;
				image_xscale = 2 * i;
				image_yscale = 1;
				image_speed = 0.66;

				do_contact_kill = function() {
					scr_afterimagefast();
				};

				var targetyscale = 4;

				if (other.is_buffed) {
					damage = 35;
					scr_lerpvar("hspeed", 1 * i, 20 * i, 80, 2, "in");
				} else {
					targetyscale = 2;
					damage = 25;
					scr_lerpvar("hspeed", 2 * i, 15 * i, 50, 1, "in");
				}

				depth = other.depth - 1;
				scr_lerpvar("image_yscale", image_yscale, targetyscale, 15, 1, "out");
				scr_doom(self, 100);
			}
		}
	}

	if (contimer == (TIME_LAND + 4))
		contact_damage = 0;

	if (contimer == TIME_TALK) {
		if (startxscale == -1) {
			scr_speaker("orange");
			msgsetsubloc(0, "~1* Now you'll see what I can do when~2I'm not hungry!!", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_orange_miniboss_slash_Step_0_gml_430_0");
			d_make_plat(0, 1);
		}
	}

	if (contimer >= (TIME_RECOVER - 20)) {
	}

	if (contimer == TIME_RECOVER) {
		con = -1;
		is_buffed = false;
		contimer = 0;
	}
} else if (con == 110) {
	if (contimer == 1) {
		contact_damage = 0;
		rotation_speed = 0;
		rotation_speed_target = 0;
		_remx = x;
		_remy = y;
		scr_lerpvar("image_angle", image_angle, 180, 8, 2, "inout");
	}

	if (contimer >= 12 && contimer <= 30) {
		image_index = scr_approach(image_index, 0, 0.25);
		x = lerp(_remx, xstart, ease_inout_quad(clamp01((contimer - 12) / 18), 0, 1, 1));
		y = lerp(_remy, ystart, ease_inout_quad(clamp01((contimer - 12) / 18), 0, 1, 1));
	}

	if (contimer == 30)
		waiting = 2;
} else if (con == 111) {
	if (contimer == 1) {
		scr_lerpvar("image_index", 0, 5, 5);

		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange) {
				force_animation(2011);
				image_speed = 0;
				sprite_image_index = 0;
			}
		}
	}

	if ((contimer >= 10 && contimer <= 13) || (contimer >= 22 && contimer <= 25)) {
		var tt = ((contimer - 10) % 12) / 4;
		x = lerp(xstart, xstart - (60 * image_xscale), ease_in_quad(tt, 0, 1, 1));
	}

	with (obj_plat_enm_orange_miniboss) {
		if (shaketimer > 0) {
			con = 130;
			contimer = 0;
			shaketimer = 99999;
			other.con = 120;
			other.contimer = 0;
		}
	}

	if (contimer == 13 || contimer == 25) {
		snd_stop(snd_punchmed);
		snd_play(snd_punchmed);

		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange)
				sprite_image_index = 1;
		}

		snd_play(snd_glove_launch, 0.7, 1.2);

		if (contimer == 25) {
			su_act.blocked = 2;
			auraalph = 1;
			snd_play(snd_weaponpull, 0.8, 1.5);
			scr_plat_cool_zoom();

			with (obj_plat_game)
				hitstop = 0;
		}

		for (var i = -1; i < 2; i += 2) {
			with (instance_create(x - (34 * image_xscale), y + (20 * i * image_xscale), obj_animation)) {
				sprite_index = spr_plat_impact_shatter;
				image_speed = 0.5;
				vspeed = 6 * i;

				if (other.image_xscale > 0)
					vspeed = -vspeed;

				friction = 0.5;
				scr_darksize();
				image_xscale = i * 2;
				image_angle = (90 * other.image_xscale) + (15 * i);
			}
		}
	}

	if ((contimer >= 16 && contimer <= 21) || (contimer >= 26 && contimer <= 43)) {
		var tt = 0;

		if (contimer < 22)
			tt = ((contimer - 16) % 12) / 5;
		else
			tt = max(0, (contimer - 38) / 5);

		x = lerp(xstart - (60 * image_xscale), xstart, ease_in_quad(tt, 0, 1, 1));
	}

	if (contimer == 16 || contimer == 28) {
		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange)
				sprite_image_index = 2;
		}
	}

	if (contimer == 19 || contimer == 31) {
		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange)
				sprite_image_index = 0;
		}
	}

	if (contimer == 46) {
		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange)
				force_animation(7981);
		}

		con = 112;
		contimer = 0;
	}
} else if (con == 112) {
	su_act.blocked = 2;

	if (contimer == 1) {
		scr_lerpvar("image_index", 5, 0, 5);
		scr_lerpvar("y", y, y + 115 + (40 * image_xscale), 20, 2, "inout");
		var cx = camerax();
		scr_lerpvar("x", x, (cx + 320) - (700 * image_xscale), 20, 1, "in");
	}

	if (contimer >= 30) {
		con = 113;
		contimer = 0;
	}
} else if (con == 113) {
	var duration = 40 + (10 * startxscale);

	if (contimer == 1) {
		contact_damage = 0;
		image_xscale = -image_xscale;
		var cx = camerax();
		x = cx + 320 + (700 * image_xscale);
		scr_lerpvar("x", x, (cx + 320) - (700 * image_xscale), duration);
	}

	if (contimer == 2)
		parallax_depth = 0.5;

	if (contimer == duration) {
		repeats++;

		if ((repeats == 3 && startxscale == 1) || (repeats == 4 && startxscale == -1)) {
			con = 115;

			if (startxscale == -1)
				y += 80;
		} else {
			con = 114;
		}

		contimer = 0;
	}
} else if (con == 114) {
	if (contimer == 1) {
		contact_damage = 30;
		image_xscale = -image_xscale;
		parallax_depth = 0;
		su_act.blocked = 2;
		var cx = camerax();
		x = cx + 320 + (700 * image_xscale);
		var targx = (cx + 320) - (700 * image_xscale);
		snd_play(motor_upper_2, 1, 0.7);
		create_telegraph();
	}

	if (contimer == 15) {
		var cx = camerax();
		var targx = (cx + 320) - (700 * image_xscale);
		scr_lerpvar("x", x, targx, 20);
		snd_play(snd_heavy_passing, 1, 1);
	}

	if (contimer > 15) {
		with (scr_afterimage_monochrome(4235519, 1))
			image_alpha = 0.25;

		repeat (2) {
			with (instance_create(x + random_range(-40, 40), y + random_range(-40, 40), obj_marker)) {
				depth = other.depth + 1;
				sprite_index = spr_bhero_flame;
				image_blend = c_orange;
				image_xscale = random_range(0.5, 1);
				image_yscale = image_xscale;
				hspeed = other.image_xscale * random_range(3, 6);
				var decaytimer = irandom_range(15, 35);
				scr_lerpvar("image_xscale", image_xscale, 0, decaytimer, 1, "out");
				scr_lerpvar("image_yscale", image_yscale, 0, decaytimer, 1, "out");
				scr_doom(self, decaytimer);
			}
		}
	}

	if (contimer == 30) {
		con = 113;
		contimer = 0;
	}
} else if (con == 115) {
	if (contimer == 1) {
		image_index = 5;
		contact_damage = 30;
		image_xscale = -image_xscale;
		parallax_depth = 0;
		su_act.blocked = 2;
		var cx = camerax();
		x = cx + 320 + (700 * image_xscale);
		var targx = (cx + 320) - (20 * image_xscale);
		snd_play(motor_upper_2, 1, 0.7);
		create_telegraph();
	}

	if (contimer == 10) {
		snd_play(snd_heavy_passing, 1, 1);
		var cx = camerax();
		var targx = (cx + 320) - (20 * image_xscale);
		scr_lerpvar("x", x, targx, 15);

		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange) {
				force_animation(5735);
				vspeed = -16;
			}
		}
	}

	if (contimer > 10 && contimer < 25) {
		with (scr_afterimage_monochrome(4235519, 1))
			image_alpha = 0.25;
	}

	if (contimer == 25) {
		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_orange)
				force_animation(7981);
		}

		scr_shakeobj();

		with (obj_plat_camera)
			shakey = 12;

		if (startxscale == 1) {
			for (var i = 1; i < 5; i++) {
				var ai = instance_create_depth(camerax() + 320, y, 100000, obj_afterimage_screen);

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

		snd_stop(snd_jump);
		snd_stop(snd_whack_absurdlyloud);
		snd_play(snd_jump, 0.4, 1.3);
		snd_play(snd_whack_absurdlyloud, 0.1, 0.9);

		for (var i = -1; i < 2; i += 2) {
			with (instance_create(x - (34 * image_xscale), y + (20 * i * image_xscale), obj_animation)) {
				sprite_index = spr_plat_impact_shatter;
				image_speed = 0.5;
				vspeed = 6 * i;

				if (other.image_xscale > 0)
					vspeed = -vspeed;

				friction = 0.5;
				scr_darksize();
				image_xscale = i * 2;
				image_angle = (90 * other.image_xscale) + (15 * i);
			}
		}

		var fist = instance_create(x, y + 46, obj_plat_bulletred);

		with (fist) {
			sprite_index = spr_forange_shockwave;

			do_contact_kill = function() {
				scr_afterimagefast();
			};

			rudebuster_clearable = true;
			image_xscale = 2 * other.image_xscale;
			image_yscale = 1;
			image_speed = 0.66;
			var targetyscale = 3;
			damage = 0;
			scr_delay_var("damage", 25, 3);
			scr_lerpvar("hspeed", 2 * other.image_xscale, 15 * other.image_xscale, 100, 2, "in");
			depth = other.depth - 1;
			scr_lerpvar("image_yscale", image_yscale, targetyscale, 35, 1, "out");
			scr_doom(self, 100);
		}
	}

	if (contimer == 28)
		contact_damage = 0;

	if (contimer == 35) {
		remaining_combo = remaining_combo_max;
		auraalph = 0;
		su_act.blocked = 1;
		con = 116;
		contimer = 0;
	}
} else if (con == 116) {
	if (contimer == 180) {
		scr_speaker("orange");
		msgsetsubloc(0, "~1* I'm still gonna win!", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_plat_enm_orange_miniboss_slash_Step_0_gml_754_0");
		d_make_plat(0, 1);
	}
} else if (con == 120) {
	if (contimer == 1) {
		snd_play(snd_b);
		sprite_index = spr_forange_largeglove_angry;
		image_yscale = -image_yscale;
	}

	if (contimer == 31) {
		sprite_index = spr_forange_largeglove;
		scr_lerpvar("image_index", 0, 5, 5);
	}

	if (contimer == 41)
		hspeed = -40 * image_xscale;

	if (contimer == 44) {
		hspeed = 0;
		snd_play(snd_punchmed);

		with (obj_plat_enm_orange_miniboss) {
			if (shaketimer > 0) {
				shaketimer = 0;
				bounce_impact(45);
			}
		}
	}

	if (contimer == 87) {
		image_index = 0;
		bounce_impact(112);
	}
} else if (con == 150) {
	contact_damage = 0;
	hp = 1;
	su_act.blocked = true;
	shake = 0;
	timer++;
	stored_speed = speed;

	if (timer == 4 && queue_sound) {
		var snd = snd_play(snd_criticalswing, 0.7, 1.15);
		snd_pitch_time(snd, 0.9, 20);
		queue_sound = false;
	}

	if (timer <= 20) {
		xscale_mod = 1 - (cos(degtorad((timer / 20) * 270)) * 0.05 * (20 - timer));
		yscale_mod = 1 + (cos(degtorad((timer / 20) * 270)) * 0.05 * (20 - timer));
	}

	var maxspeed = 30;
	var accel = 5.5;
	var lastdir = direction;
	speed = scr_approach(speed, maxspeed, accel);

	with (scr_afterimage()) {
		image_xscale = other.image_xscale * other.xscale_mod;
		image_yscale = other.image_yscale * other.yscale_mod;
		image_alpha = 0.3;
	}

	xscale_mod = scr_approach(xscale_mod, 1.3, 0.1);
	yscale_mod = scr_approach(yscale_mod, 0.7, 0.1);

	with (obj_dw_fcastle_orange_gauntlet) {
		with (npc_orange)
			force_animation(7635);
	}

	event_user(9);
	image_angle = direction;

	if (image_xscale < 0)
		image_angle += 180;
}

rotation_speed = scr_approach(rotation_speed, rotation_speed_target, 0.2);
image_angle += (rotation_speed * rotation_flip);
