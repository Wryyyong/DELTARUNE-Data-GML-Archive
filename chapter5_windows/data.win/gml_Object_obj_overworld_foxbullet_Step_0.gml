pickup_cooldown--;
timer += timer_inc;
t++;

if (held) {
	if (can_transform == 99) {
		var fwall = instance_place(x, y, obj_plat_fusumawall);
		can_transform = false;

		if (instance_exists(fwall))
			can_transform = depth > fwall.depth;
	}

	reflect_jump_y = 120;
	gravity = 0;
	vspeed = 0;
	hspeed = 0;

	if (pickup_style <= 1) {
		image_speed = 0;

		with (obj_overworld_foxbullet) {
			if (pickup_style == 4 && idling) {
				var dist = point_distance(x, y, other.x, other.y);
				var spd = clamp01(inverselerp(120, 40, dist)) * 0.5;

				if (spd > 0) {
					spd += 0.25;
					other.sprite_index = spr_dw_garden_fox_run;
					other.image_speed = spd;

					if (x > other.x)
						other.image_xscale = 2;
					else
						other.image_xscale = -2;
				}
			}
		}

		if (image_speed == 0) {
			sprite_index = spr_dw_garden_fox_held;

			if (global.facing == 1)
				image_xscale = 2;
			else if (global.facing == 3)
				image_xscale = -2;

			if (x != lastx || y != lasty)
				image_speed = lerp(0.15, 0.3, clamp01(abs(point_distance(lastx, lasty, x, y)) / 8));
		}
	}

	if (pickup_style == 2 || !can_transform) {
	} else if (pickup_style == 3) {
		sprite_index = spr_dog_walk;
		image_speed = 0;

		with (obj_overworld_foxbullet) {
			if (pickup_style == 4 && idling) {
				var dist = point_distance(x, y, other.x, other.y);
				var spd = clamp01(inverselerp(120, 40, dist)) * 0.5;

				if (spd > 0) {
					spd += 0.25;
					other.image_speed = spd;

					if (x > other.x)
						other.image_xscale = -2;
					else
						other.image_xscale = 2;
				}
			}
		}

		if (image_speed == 0) {
			if (global.facing == 1)
				image_xscale = -2;
			else if (global.facing == 3)
				image_xscale = 2;
		}

		if (fox_index >= 10 && flag >= 0)
			global.flag[flag] = scr_set_bitmask_value(global.flag[flag], fox_index, 1, 1);
	} else if (pickup_style == 4) {
		sprite_index = spr_glass_of_water;

		if (fox_index >= 10 && flag >= 0)
			global.flag[flag] = scr_set_bitmask_value(global.flag[flag], fox_index, 1, 1);
	} else if (pickup_style == 5) {
		sprite_index = spr_seth_carried_centered_blush;
		image_speed = 0;

		if (global.facing == 1)
			image_xscale = -2;
		else if (global.facing == 3)
			image_xscale = 2;

		if (dialoguecon == 0 && scr_trigcheck("foxdialogue")) {
			dialoguecon = 1;
			global.interact = 1;
			scr_speaker("seth");
			msgsetsubloc(0, "~1* This..^1. this is embarrassing~2for both of us^1, you know!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_overworld_foxbullet_slash_Step_0_gml_92_0");
			msgnextsubloc("~1* Now hurry up and put me down!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_overworld_foxbullet_slash_Step_0_gml_93_0");
			msgnextsubloc("~1* ..^1. or at least carry me in a~2more reverent fashion./%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_overworld_foxbullet_slash_Step_0_gml_94_0");
			d_make();

			if (fox_index >= 10 && flag >= 0)
				global.flag[flag] = scr_set_bitmask_value(global.flag[flag], fox_index, 1, 1);
		}
	} else if (pickup_style == 6) {
		sprite_index = spr_aqua_collapsed_centered;
		image_speed = 0;

		if (global.facing == 1)
			image_xscale = -2;
		else if (global.facing == 3)
			image_xscale = 2;

		if (dialoguecon == 0 && scr_trigcheck("foxdialogue")) {
			dialoguecon = 1;
			global.interact = 1;
			scr_speaker("aqua");
			msgsetsubloc(0, "~1* Uee hee hee^1, am I a puzzle?~2Did you figure me out?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_overworld_foxbullet_slash_Step_0_gml_113_0");
			msgnextsubloc("~1* Seth^1, look^1! They solved me^1!~2I melted^1! Melted^1, hahaha!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_overworld_foxbullet_slash_Step_0_gml_114_0");
			d_make();

			if (fox_index >= 10 && flag >= 0)
				global.flag[flag] = scr_set_bitmask_value(global.flag[flag], fox_index, 1, 1);
		}
	}

	lastx = x;
	lasty = y;

	if (dialoguecon == 1 && !i_ex(obj_dialoguer)) {
		dialoguecon = 2;
		global.interact = 0;
	}

	exit;
}

if (reflection_enabled)
	reflect_jump_y = (y - reflection_anchor) * -1.5;

if (is_culled && move_pattern != 4)
	exit;

if (idling > 0) {
	if (t == 6) {
		if (scr_trigcheck_ext("chaos_zone", self))
			idling = false;

		with (instance_place(x, y, obj_solidenemy_2)) {
			other.idling = 2;
			other.timer = 0;

			if (instance_exists(obj_dw_fcastle_foxhunt)) {
				if (image_blend == c_red)
					other.depth = 10050000;

				if (image_blend == c_yellow)
					other.depth = 10150000;

				if (image_blend == c_green)
					other.depth = 10250000;

				if (image_blend == c_aqua)
					other.depth = 94000;

				if (image_blend == c_white)
					other.depth = 10360000;

				if (image_blend == c_blue)
					other.depth = 10450000;

				if (image_blend == c_fuchsia)
					other.depth = 96000;

				if (image_blend == c_black)
					other.depth = 10650000;
			}
		}
	}

	if (idling == 2) {
		if (timer == 1) {
			if (sprite_index != spr_rock3d_held) {
				if (pickup_style < 2) {
					image_speed = 1;
					sprite_index = spr_dw_garden_fox_run;
				} else if (pickup_style == 3) {
					image_speed = 1;
				} else if (pickup_style == 5) {
					scr_sprite_centered(6749);
					pickup_cooldown = 9999;
				} else if (pickup_style == 6) {
					scr_sprite_centered(4562);
					pickup_cooldown = 9999;
				}
			}
		}

		if (timer == 15) {
			image_speed = 0.5;
			snd_play(snd_fall);
			pickup_cooldown = 999;
			depth = 10700100;
			gravity = 1;
			vspeed = 2;
		}

		reflection_anchor = 999999;
		__silhouette = 5463;

		if (instance_exists(obj_dw_fcastle_foxhunt) && timer == 30 && pickup_style < 2)
			obj_dw_fcastle_foxhunt.falling_fox = self;

		if (timer >= 100)
			instance_destroy();
	} else {
		if (gravity > 0) {
			if (y > ystart) {
				y = ystart;
				gravity = 0;
				vspeed = 0;
				hspeed = 0;
			}
		}

		if (timer >= 6) {
			if (!skipdepth) {
				scr_depth(self, -26);

				if (sprite_index != spr_rock3d_held) {
					if (pickup_style == 4)
						scr_depth(self, -40);

					if (pickup_style == 5)
						scr_depth(self, -60);

					if (pickup_style == 6)
						scr_depth(self, -40);
				}
			}

			if (pickup_style <= 1) {
				if (!skipdepth)
					scr_depth(self, -20);

				image_speed = 0;

				with (obj_overworld_foxbullet) {
					if (pickup_style == 4 && idling == 1 && !held && sprite_index != spr_rock3d_held && other.sprite_index != spr_rock3d_held) {
						var dist = point_distance(x, y, other.x, other.y);
						var spd = clamp01(inverselerp(120, 40, dist)) * 0.5;

						if (spd > 0) {
							other.sprite_index = spr_dw_garden_fox_run;
							other.image_speed = 0.5;

							if (x > other.x)
								other.image_xscale = 2;
							else
								other.image_xscale = -2;

							other.x = scr_approach(other.x, x, 6);
							other.y = scr_approach(other.y, y, 6);
						}

						if (dist < 20) {
							other.image_speed = 0;
							snd_play(snd_item);
							instance_destroy();
						}
					}
				}

				if (image_speed == 0) {
					image_speed = 0.25;
					sprite_index = spr_dw_garden_fox_idle;
				}
			}

			if (pickup_style == 3) {
				image_speed = 0;

				with (obj_overworld_foxbullet) {
					if (pickup_style == 4 && idling == 1 && !held && sprite_index != spr_rock3d_held && other.sprite_index != spr_rock3d_held) {
						var dist = point_distance(x, y, other.x, other.y);
						var spd = clamp01(inverselerp(120, 40, dist)) * 0.5;

						if (spd > 0) {
							other.image_speed = 0.5;

							if (x > other.x)
								other.image_xscale = -2;
							else
								other.image_xscale = 2;

							other.x = scr_approach(other.x, x, 6);
							other.y = scr_approach(other.y, y, 6);
						}

						if (dist < 20) {
							other.image_speed = 0;
							image_index = 0;
							snd_play(snd_item);
							instance_destroy();
						}
					}
				}
			}
		}
	}

	exit;
} else {
	reflection_anchor = ystart;
}

if (is_fox) {
	if (reveal_fox) {
		if (pickup_style >= 2) {
			if (sprite_index != spr_rock3d_held && !scr_trigcheck_ext("outer", id)) {
				sprite_index = spr_rock3d_held;
				image_speed = 0.25;
			}
		} else {
			sprite_index = spr_dw_garden_fox_run;
			image_speed = 0.25;
		}
	} else {
		sprite_index = spr_smallbullet;
	}
}

image_alpha = 1 - (2 * array_get(scr_platswap_yscale(), 0));
visible = image_alpha > 0;

if (timer >= 2) {
	if (image_alpha < 1)
		image_alpha += 0.1;

	if (image_alpha >= 1)
		active = 1;
}

if (amp_h == -1)
	amp_h = amp;

if (t < 6)
	exit;

var hs = x;

if (move_pattern == 0) {
	var d2r = (timer * freq) + degtorad(offset);
	x = xstart + (sin(d2r) * amp_h);
} else if (move_pattern == 1) {
	var d2r = (timer * freq) + degtorad(offset);
	y = ystart + (sin(d2r) * amp);
} else if (move_pattern == 2) {
	var d2r = (timer * freq) + degtorad(offset);
	x = xstart + (sin(d2r) * amp_h);
	y = ystart + (cos(d2r) * amp);
} else if (move_pattern == 3) {
	var d2r = (timer * freq) + degtorad(offset);
	x = xstart + (clamp(2 * sin(d2r), -1, 1) * amp_h);
	y = ystart + (clamp(2 * cos(d2r), -1, 1) * amp);
} else if (move_pattern == 4) {
	reflection_enabled = true;

	if (y >= ystart) {
		vspeed = random_range(-14, -9);
		hspeed = random_range(-5, 5);

		if (x <= (xstart - amp_h)) {
			hspeed = 3;
		} else if (x >= (xstart + amp_h)) {
			hspeed = -3;
		} else if (pickup_style >= 2) {
			if (sprite_index != spr_rock3d_held && !scr_trigcheck_ext("outer", id))
				sprite_index = spr_rock3d_held;
		}

		gravity = 2;
	} else if (vspeed == 0) {
		gravity = 2;
	}
}

if (!skipdepth)
	scr_depth(self, -20);

if (move_pattern == 4) {
	image_xscale = 2 * sign(hspeed);

	if (hspeed == 0)
		image_xscale = 2;
} else {
	hs = sign(x - hs);

	if (hs == 0)
		hs = 1;

	image_xscale = 2 * hs;
}
