if (!init) {
	draw_func = -1;
	scr_addtoselfshadows(true, id, false, true);
	init = true;
}

timer++;
pickup_cooldown--;

if (frozen && con != -1) {
	if (global.interact == 1)
		global.interact = 0;

	if (con == 1) {
		con = 0;
		image_xscale = 2;
		image_yscale = 2;
	}

	with (obj_dw_garden_secretfox) {
		if (con == 1 || con == 2) {
			con = 3;
			hspeed = 0;
			vspeed = 0;
			timer = 0;
			fromsun_visible = true;
		}
	}

	con = -1;
}

if (con == 1) {
	if ((timer % 3) == 1) {
		fox_x = irandom_range(-8, 8) * 2;
		fox_y = irandom_range(-8, 0) * 2;

		with (obj_dw_garden_secretfox) {
			if (!bromide_muted)
				snd_play(snd_chomp, 0.7, 1.5 + (0.1 * other.timer));
		}
	}

	x_scale = scr_approach(x_scale, 0, 0.05);
	image_xscale = scr_approach(image_xscale, 0, 0.05);
	image_yscale = scr_approach(image_yscale, 0, 0.05);

	if (x_scale == 0 && image_yscale == 0) {
		con = 2;
		can_interact = false;

		with (obj_mainchara)
			holding_item = -4;

		held = false;
		has_summoned_the_sun = 0;

		with (obj_dw_garden_secretfox) {
			x = other.x;
			y = other.y;
			hspeed = 0;
			vspeed = 0;
			con = 3;
			timer = 0;
			fromsun_visible = true;
		}

		x = xstart;
		y = ystart;
	}
}

if (con == 2) {
	if (global.interact == 1 && !d_ex() && !instance_exists(obj_dw_bromide))
		global.interact = 0;

	collision.x = -9999;

	if (instance_number(obj_dw_garden_secretfox) == 0) {
		if (x_scale != 2) {
			scr_depth(self, -40);
			x_scale = 2;

			with (obj_dw_garden_secretfox) {
				if (!bromide_muted)
					snd_play(snd_wing);
			}

			scr_lerpvar("image_xscale", image_xscale, 2, 10, 1, "out");
			scr_lerpvar("image_yscale", image_yscale, 2, 10, 1, "out");

			with (instance_create(x - 80, y - 140, obj_animation)) {
				sprite_index = spr_poof;
				image_xscale = 2;
				image_yscale = 2;
				image_speed = 0.5;
				depth = 30000;
			}
		}

		var left = x - (0.5 * sprite_width);
		var top = y - (0.5 * sprite_width);
		var right = image_xscale * 0.5;
		var bottom = image_yscale * 0.25;

		if (image_xscale == 2 && image_yscale == 2) {
			can_interact = true;

			if (held || !collision_rectangle(x - 40, y - 100, x + 40, y + 100, obj_mainchara, false, true))
				con = 0;
		}
	}

	exit;
}

custom_depth = con == 1;

if (held) {
	lastx = x;
	lasty = y;
	collision.x = -9999;

	if (summon_the_sun && !has_summoned_the_sun) {
		has_summoned_the_sun = true;

		with (obj_parallax_cliffs)
			scr_script_delayed(turn_sun_into_fox, 20);
	}

	if (summon_the_sun && instance_number(obj_dw_garden_secretfox) == 0) {
		with (obj_parallax_cliffs) {
			if (suny > 0) {
				var target_suny = 1.25;
				suny = lerp(suny, target_suny, 0.1);
			}
		}
	}

	if (con == 1)
		depth = 20000;

	exit;
} else if (summon_the_sun && !frozen) {
	with (obj_parallax_cliffs) {
		if (instance_exists(obj_dw_garden_secretfox))
			continue;

		var dist = point_distance(other.x + 20, other.y + 20, obj_mainchara.x + 18, obj_mainchara.y + 30);
		var target_suny = lerp(music_sun_y_min, 1.25, clamp01((200 - (dist - 80)) / 200));
		suny = lerp(suny, target_suny, 0.1);
	}
}

if (con == 5) {
	if (timer == 20) {
		visible = 0;
		frozen = true;

		with (instance_create(x, y, obj_animation)) {
			sprite_index = spr_facade_diner_stool_sink;
			image_speed = 0.25;
			scr_darksize();
			depth = other.depth;
			scr_addtosunshadows(id);
			snd_play(snd_reverse_splat);
		}

		with (instance_place(x, y, obj_floorswitch))
			scr_delay_var("force_press", 1, 16);
	}
}

if (con == 100) {
	if (frozen)
		exit;

	if (timer == 1) {
		var xx = x;
		var yy = y;
		x = anchor_x;
		y = anchor_y;

		if (collision_rectangle(bbox_left + 12, bbox_top + 12, bbox_right - 12, bbox_bottom - 4, obj_solidblock, false, true)) {
		} else {
			with (instance_place(x, y, obj_floorswitch)) {
				if (!pressed) {
					with (obj_dw_garden_secretfox) {
						if (con == 1 || con == 2) {
							con = 3;
							hspeed = 0;
							vspeed = 0;
							timer = 0;
							fromsun_visible = true;
						}
					}
				}
			}
		}

		x = xx;
		y = yy;
	}

	if (timer == 13) {
		snd_stop(snd_fall);

		if (collision_rectangle(bbox_left + 12, bbox_top + 12, bbox_right - 12, bbox_bottom - 4, obj_solidblock, false, true)) {
			scr_jump_to_point(lastx, lasty, 12, 6);
			snd_play(snd_bump);
		} else {
			con = 0;
			global.interact = 0;

			with (instance_place(x, y, obj_floorswitch)) {
				if (!pressed) {
					other.con = 5;
					other.timer = 0;

					with (other) {
						scr_lerpvar("x", x, other.x + (0.5 * other.sprite_width), 15);
						scr_lerpvar("y", y, other.y + (0.5 * other.sprite_height) + 8, 15);
					}
				}
			}
		}
	} else if (timer == 26) {
		held = true;
		obj_mainchara.holding_item = self;
		con = 0;
		global.interact = 0;
	}
} else if (con == 0 && can_interact) {
	collision.x = x - (0.5 * sprite_width);
	collision.y = y - (0.5 * sprite_height);
	collision.image_xscale = image_xscale * 0.5;
	collision.image_yscale = image_yscale * 0.25;
} else if (!can_interact) {
	collision.x = -9999;
}
