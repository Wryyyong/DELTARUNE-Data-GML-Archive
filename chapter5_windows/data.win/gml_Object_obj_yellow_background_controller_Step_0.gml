if (global.pause_plat)
	exit;

sinertimer++;

if (movecon == -1) {
}

if (movecon == 0) {
	if (i_ex(obj_plat_player)) {
		if (scr_trigcheck_ext("default_anchor", 910)) {
			anchoroffset_x = 560;
			anchoroffset_y = 100;
		} else if (scr_trigcheck_ext("bottom_anchor", 910)) {
			anchoroffset_x = 400;
			anchoroffset_y = 140;
		} else if (scr_trigcheck_ext("bottom_right_anchor", 910)) {
			anchoroffset_x = 560;
			anchoroffset_y = -40;
		} else if (scr_trigcheck_ext("middle_anchor", 910)) {
			anchoroffset_x = 300;
			anchoroffset_y = -120;
		} else if (scr_trigcheck_ext("top_right_anchor", 910)) {
			anchoroffset_x = 560;
			anchoroffset_y = -80;
		}

		var cx = camerax();
		var cy = cameray();
		var anchorx = cx + anchoroffset_x;
		var anchory = cy + anchoroffset_y;

		if (x < (anchorx - 20)) {
			if (hspeed >= 0)
				hspeed += 0.25;
			else if (hspeed < 0)
				hspeed += 0.5;
		} else if (x > (anchorx + 20)) {
			if (hspeed > 0)
				hspeed -= 0.5;
			else if (hspeed <= 0)
				hspeed -= 0.25;
		}

		if (y < (anchory - 20)) {
			if (vspeed >= 0)
				vspeed += 0.25;
			else if (vspeed < 0)
				vspeed += 0.5;
		} else if (y > (anchory + 20)) {
			if (vspeed > 0)
				vspeed -= 0.5;
			else if (vspeed <= 0)
				vspeed -= 0.25;
		}

		hspeed = clamp(hspeed, -14, 14);
		vspeed = clamp(vspeed, -12, 12);
	} else {
		hspeed = scr_approach(hspeed, 0, 0.2);
		vspeed = scr_approach(vspeed, 0, 0.2);
	}
} else if (movecon == 1) {
	hspeed = scr_approach(hspeed, 0, 0.18);
	vspeed = scr_approach(vspeed, 0, 0.18);
	var gm = scr_genmarker("yellow_position_end");
	y = lerp(y, gm.y, 0.1);
	finaltimer++;

	if (finaltimer == 30) {
		sprite_index = spr_yellow_fidgeting;
		image_speed = 0;
		image_xscale = 2;
	}

	if (finaltimer == 120)
		visible = 0;

	var yel = id;

	with (obj_dw_fcastle_yellowblue) {
		with (npc_blue_atstart) {
			depth = yel.depth + 1;

			if (parallax_depth < 0.6) {
				parallax_depth = 0.6;
				fog_alpha = 0.4;
				animstate = 7;
				physics = 0;
				wallcollision = 0;
				x = yel.x + 1000;
				ystart = yel.y - 300;
				image_xscale = 2;
				force_animation(6658);
			}

			x = lerp(x, yel.x + 84, 0.1);
			ystart = lerp(ystart, yel.y + 100, 0.1);

			if (yel.finaltimer == 120) {
				animstate = 7;
				force_animation(5600);
				sprite_image_index = 0;
				image_speed = 0;
			}

			if (yel.finaltimer == 220) {
				force_animation(3044);
				sprite_image_index = 0;
				animstate = 2;
				image_speed = 0;
			}

			if (yel.finaltimer == 224)
				sprite_image_index = 1;

			if (yel.finaltimer == 227) {
				force_animation(7740);
				image_speed = 0.25;
				animstate = 7;
			}

			if (yel.finaltimer == 250) {
				force_animation(2158);
				yel.movecon = 2;
				yel.hspeed = 0;
				yel.vspeed = 0;
				animstate = 7;
			}
		}
	}
} else if (movecon == 2) {
	hspeed = scr_approach(hspeed, 7, 0.35);
	vspeed = scr_approach(vspeed, -12, 0.3);
	var yel = id;

	with (obj_dw_fcastle_yellowblue) {
		with (npc_blue_atstart) {
			depth = yel.depth + 1;
			x = yel.x + 84;
			ystart = yel.y + 100;
		}
	}
}

if ((sinertimer % 4) == 0 && scr_onscreen_tolerance(self, 250)) {
	if (!visible) {
		var yel = id;

		with (obj_dw_fcastle_yellowblue) {
			with (npc_blue_atstart) {
				yel.parallax_x = parallax_x - 40;
				yel.parallax_y = parallax_y - 40;
				yel.parallax_depth = parallax_depth;
			}
		}
	}

	spawn_petals(x + 36, y + 104, depth + (1000 * parallax_depth), 0.1, parallax_depth);
}

with (obj_blue_platform) {
	if (explodetimer > 0) {
		other.sprite_index = spr_yellow_shoot_background;
		var pd = other.parallax_depth;

		if (explodetimer == 5) {
			stop_sound();
			scr_lerpvar_instance(other, "image_index", 0, 4, 10);
			var spawnx = other.x + 2;
			var spawny = other.y + 50;

			with (instance_create_depth(spawnx, spawny, other.depth, obj_marker_parallax)) {
				_hspeed = (other.x - x) / 5;
				_vspeed = (other.y - y) / 5;
				sprite_index = spr_smallbullet;
				image_xscale = 1;
				image_yscale = 1;
				parallax_depth = pd;
				image_blend = c_yellow;
				snd_play(snd_whack_absurdlyloud, 0.1, 1);
				snd_play(snd_glove_launch, 1, 1);

				step_func = function() {
					if (!global.pause_plat) {
						var steps = 4;

						repeat (steps) {
							parallax_depth -= (0.12 / steps);
							image_xscale += (0.2 / steps);
							image_yscale += (0.2 / steps);
							x += (_hspeed / steps);
							y += (_vspeed / steps);
							scr_afterimage_monochrome_parallax(65535, false, parallax_depth).image_alpha = 0.3;
						}
					}
				};

				scr_doom(self, 5);
			}
		}
	}
}

with (obj_shootable_terrain) {
	if (explodetimer > 0 && image_index == 0) {
		with (obj_dw_fcastle_yellowblue) {
			with (yellow_bubble)
				instance_destroy();
		}

		other.sprite_index = spr_yellow_shoot;
		other.sprite_index = spr_yellow_shoot_background;
		var pd = other.parallax_depth;

		if (explodetimer == 5) {
			stop_sound();
			scr_lerpvar_instance(other, "image_index", 0, 4, 10);
			var spawnx = other.x + 2;
			var spawny = other.y + 50;

			with (instance_create_depth(other.parallax_x + 2, other.parallax_y + 25, other.depth, obj_animation)) {
				sprite_index = spr_smokepuff;
				image_blend = c_yellow;
				image_xscale = 0.5;
				image_yscale = 0.5;
				image_speed = 0.5;
			}

			with (instance_create_depth(spawnx, spawny, other.depth, obj_marker_parallax)) {
				_hspeed = ((other.x + (0.5 * other.sprite_width)) - x) / 5;
				_vspeed = ((other.y + (0.5 * other.sprite_height)) - y) / 5;
				sprite_index = spr_smallbullet;
				image_xscale = 1;
				image_yscale = 1;
				parallax_depth = pd;
				image_blend = c_yellow;
				snd_play(snd_whack_absurdlyloud, 0.1, 1);
				snd_play(snd_glove_launch, 1, 1);

				step_func = function() {
					if (!global.pause_plat) {
						var steps = 4;

						repeat (steps) {
							parallax_depth -= (0.12 / steps);
							image_xscale += (0.2 / steps);
							image_yscale += (0.2 / steps);
							x += (_hspeed / steps);
							y += (_vspeed / steps);
							scr_afterimage_monochrome_parallax(65535, false, parallax_depth).image_alpha = 0.3;
						}
					}
				};

				scr_doom(self, 5);
			}
		}
	}
}
