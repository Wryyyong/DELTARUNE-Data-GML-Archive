if (instance_exists(obj_dw_bromide) || instance_exists(obj_battlecontroller))
	bromide_muted = true;
else if (bromide_muted)
	bromide_muted = false;

pickup_cooldown--;

if (held) {
	if (had_manual_check == -1) {
		had_manual_check = manual_check;
		manual_check = false;
	}

	sprite_index = spr_dw_garden_fox_held;
	image_speed = 0;

	if (global.facing == 1)
		image_xscale = 2;
	else if (global.facing == 3)
		image_xscale = -2;

	if (x != lastx || y != lasty)
		image_speed = lerp(0.15, 0.3, clamp01(abs(point_distance(lastx, lasty, x, y)) / 8));

	lastx = x;
	lasty = y;

	with (obj_dw_garden_shroomstack) {
		if (array_length(stack) > 0)
			stack = [];
	}

	if (instance_exists(shroom))
		shroom.targeted = false;

	shroom = -4;
	exit;
}

timer += 1;

if (fromsun) {
	visible = true;

	if (con == 0) {
		if (timer == 16) {
			sprite_index = spr_dw_garden_fox_idle;
			image_speed = 0.25;
			poofframe = 0;
			scr_lerpvar("poofframe", 0, 7, 10);
			snd_stop(snd_wing);

			if (x < -200)
				x += 10000;

			if (!bromide_muted)
				snd_play(snd_wing, 0.7);
		}

		if (poofframe == 7)
			poofframe = -1;

		if (timer == 20) {
			x += offsetx;
			y += offsety;
			anchor_x = x;
			anchor_y = y;
			fromsun_sound = snd_loop(snd_cartoon_pitterpatter);
			snd_volume(fromsun_sound, 0, 0);
		}

		if (timer == 22) {
			image_xscale = 0.1;
			image_yscale = 0.1;
			sprite_index = spr_dw_garden_fox_run;
			image_speed = 0.5;
			image_blend = c_black;
		}

		if (timer >= 22) {
			var t = clamp01((timer - 22) / 150);
			var inlerp = ease_in_quad(t, 0, 1, 1);
			image_xscale = lerp(0.1, 2, inlerp);
			var targ = -4;

			with (obj_held_mushroom) {
				if (has_summoned_the_sun)
					targ = self;
			}

			if (x > targ.x)
				image_xscale *= -1;

			image_yscale = lerp(0.1, 2, inlerp);
			image_blend = merge_color(c_lime, c_white, inlerp);
			parallaxer = 1 - inlerp;
			vspeed = 1 * inlerp;
			hspeed = ((targ.x - x) / 10) * inlerp;
			snd_volume(fromsun_sound, t * (1 - bromide_muted), 1);

			if (parallaxer == 0) {
				con = 1;
				timer = 0;
				snd_stop(fromsun_sound);

				if (!bromide_muted)
					snd_play(snd_jump);

				sprite_index = spr_dw_garden_fox_held;
			}

			if (targ.frozen) {
				con = 3;
				timer = 0;
				exit;
			}
		}

		depth = 20000;
		fromsun_visible = con != 0 || timer >= 22;
	} else if (con == 1) {
		var targ = -4;

		with (obj_held_mushroom) {
			if (has_summoned_the_sun)
				targ = self;
		}

		if (timer == 1) {
			if (x > targ.x)
				image_xscale = -2;
		}

		if (timer == 1) {
			startx = x;
			starty = y;
		}

		x = lerp(startx, targ.x, timer / 30);
		y = lerp(starty, targ.y, timer / 30) + (sin(degtorad(timer * 6)) * -80);

		if (timer >= 15) {
		}

		if (timer == 30) {
			with (targ) {
				if (object_index == obj_held_mushroom && frozen)
					break;

				con = 1;
				timer = 0;
			}

			visible = 0;
			hspeed = 0;
			vspeed = 0;
			fromsun_visible = 0;
			con = 2;
			timer = 0;
		}
	}

	if (con == 3) {
		fromsun_visible = true;

		if (timer == 1) {
			fromsun_sound = snd_loop(snd_cartoon_rettaprettip);
			snd_volume(fromsun_sound, 1 - bromide_muted, 0);
			sprite_index = spr_dw_garden_fox_run;
			image_speed = 1;
			startx = x;
			starty = y;
		}

		var inlerp = ease_out_quad(timer / 30, 0, 1, 1);
		parallaxer = inlerp;
		image_xscale = lerp(2, 0.1, inlerp);
		image_yscale = lerp(2, 0.1, inlerp);
		image_blend = merge_color(c_white, c_lime, inlerp);
		x = lerp(startx, xstart, inlerp);
		y = lerp(starty, ystart, inlerp);
		snd_volume(fromsun_sound, (1 - (parallaxer * 0.5)) * (1 - bromide_muted), 1);

		if (timer == 30) {
			con = 4;
			timer = 0;
			poofframe = 0;
			fromsun_visible = 0;
			snd_stop(fromsun_sound);
			scr_lerpvar("poofframe", 0, 7, 10);

			if (!bromide_muted) {
				snd_stop(snd_wing);
				snd_play(snd_wing, 0.7);
			}

			scr_doom(self, 10);

			with (obj_parallax_cliffs) {
				sun_visible = true;
				suny = music_sun_y_min;
			}
		}
	}

	if (fromsun_visible) {
		with (obj_parallax_cliffs)
			sun_visible = false;
	}

	exit;
}

if (con == 0) {
	sprite_index = spr_dw_garden_fox_idle;
	image_speed = 0.25;

	if (manual_check && (timer % 10) == 0)
		appear();
} else if (con != 1 || timer >= 16) {
	scr_depth();
}

if (con == 1) {
	if (timer == 16) {
		if (x < -200)
			x += 10000;

		sprite_index = spr_dw_garden_fox_idle;
		image_speed = 0.25;

		with (instance_create((x - 80) + offsetx, (y - 100) + offsety, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = 50000;
		}

		if (!bromide_muted) {
			snd_stop(snd_wing);
			snd_play(snd_wing);
		}
	}

	if (timer == 20) {
		x += offsetx;
		y += offsety;
		anchor_x = x;
		anchor_y = y;
	}

	if (timer == 22) {
		visible = true;

		if (instance_exists(target_object))
			target_object.x = -999;
	}

	if (timer == 32) {
		if (canshowtail)
			showtail = true;

		if (instance_exists(shroom))
			con = 2;
		else
			con = 100;

		timer = 1;
	}
}

if (con == 2) {
	if (timer == 1) {
		startx = x;
		starty = y;
		sprite_index = spr_dw_garden_fox_run;
		image_speed = 0.5;
		var scale = sign(shroom.x - (8 * image_xscale) - x) * 2;

		if (scale != -4)
			image_xscale = scale;
	}

	if (!instance_exists(shroom)) {
		con = 2.5;
		timer = 0;
		sprite_index = spr_dw_garden_fox_idle;
		exit;
	}

	x = lerp(startx, shroom.x - (8 * image_xscale), timer / 20);
	y = lerp(starty, shroom.y, timer / 20);

	if (timer >= 20) {
		con = 3;
		timer = 0;

		if (!bromide_muted) {
			snd_stop(snd_chomp);
			snd_play(snd_chomp, 0.7, 1.5);
		}

		sprite_index = spr_dw_garden_fox_eat;
		image_speed = 1/3;
		var scale = sign(shroom.x - x) * 2;

		if (scale != 0)
			image_xscale = scale;
	}
}

if (con == 2.5) {
	if (timer == 30)
		find_new_shroom();
}

if (con == 3) {
	if (instance_exists(shroom)) {
		var shrinkspeed = 0.15 * eatspeed;
		shroom.image_xscale -= shrinkspeed;
		shroom.image_yscale -= shrinkspeed;
		shroom.hspeed = 0;
		shroom.vspeed = 0;
		shroom.state = 1;
		shroom.fakeheight = 0;

		if (shroom.image_xscale < 0) {
			instance_destroy(shroom);

			if (watering_cans) {
				global.flag[1368] = -1;
				global.flag[1363] = 1;
			}

			con = 4;
			timer = 0;
		}
	} else {
		con = 4;
		timer = 0;
	}
}

can_interact = con == 2 || con == 3 || con == 4 || con == 100;

if (con == 4) {
	if (timer == 10) {
		find_new_shroom();

		if (had_manual_check > -1) {
			manual_check = had_manual_check;
			had_manual_check = -1;
		}
	}
}

if (con == 100) {
	if (timer == 1) {
		x_lerp = scr_lerpvar("x", x, anchor_x, 15);
		y_lerp = scr_lerpvar("y", y, anchor_y, 15);
		sprite_index = spr_dw_garden_fox_run;
		image_speed = 0.5;
		var scale = sign(anchor_x - x) * 2;

		if (scale != 0)
			image_xscale = scale;
	}

	if (timer == 18) {
		if (place_meeting(x, y, obj_solidenemy_2)) {
			if (instance_exists(obj_dw_garden_mushrooms)) {
			} else {
				con = 101;
				timer = 0;
			}
		} else if (scr_trigcheck_ext("foxpanic_up", id)) {
			anchor_y = min(anchor_y, 1600);

			while (place_meeting(anchor_x, anchor_y, obj_solidblock)) {
				anchor_x += random_range(-20, 20);
				anchor_y += random_range(-20, 0);
			}

			timer = 0;
		} else if (scr_trigcheck_ext("foxpanic_right", id)) {
			anchor_x += 120;

			while (place_meeting(anchor_x, anchor_y, obj_solidblock)) {
				anchor_x += random_range(0, 20);
				anchor_y += random_range(-20, 20);
			}

			timer = 0;
		} else if (scr_trigcheck_ext("foxpanic_left", id)) {
			anchor_x -= 120;

			while (place_meeting(anchor_x, anchor_y, obj_solidblock)) {
				anchor_x += random_range(-20, 0);
				anchor_y += random_range(-20, 20);
			}

			timer = 0;
		}
	}

	if (timer == 18)
		pickup_cooldown = 20;

	if (timer == 19) {
		with (instance_create(x - 80, y - 100, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = 50000;
		}
	}

	if (timer >= 23) {
		con = 0;
		shroom = -4;

		if (instance_exists(target_object)) {
			target_object.x = x - offsetx;
			target_object.y = y - offsety;

			with (target_object)
				scr_depth();
		}

		if (!bromide_muted) {
			snd_stop(snd_wing);
			snd_play(snd_wing);
		}

		if (fromsun) {
			with (obj_parallax_cliffs)
				restore_sun_from_fox(other);
		}

		if (fromtile != -4) {
			var tileinfo = tilemap_get_at_pixel(tile_layer, x, y);
			tileinfo = tile_set_index(tileinfo, fromtile);

			if (block) {
				with (block)
					instance_destroy();
			}

			tilemap_set_at_pixel(tile_layer, tileinfo, x, y);
			instance_destroy();
		}

		if (fromasset != -4) {
			layer_sprite_alpha(fromasset, 1);
			instance_destroy();
		}
	}
}

if (con == 101) {
	if (timer == 1) {
		image_speed = 1;
		sprite_index = spr_dw_garden_fox_run;
	}

	if (timer == 15) {
		image_speed = 0.5;
		snd_play(snd_fall);
		instance_destroy();

		with (instance_create(x, y, obj_marker)) {
			scr_spritematch(other);
			gravity = 1;

			if (place_meeting(x, y, obj_solidenemy))
				depth = 1450600;
			else
				depth = other.depth;

			vspeed = 2;
			scr_doom(self, 200);
		}
	}
}

if (fromsun)
	exit;

var vis = (fromsun && fromsun_visible) || (con != 0 && !(con == 1 && timer < 20));

if (!can_interact && !vis && con != 1) {
	if (x >= -200)
		x -= 10000;
}
