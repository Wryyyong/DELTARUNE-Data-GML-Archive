var wc = instance_find(obj_plat_windcontroller_new, 0);

if (!init) {
	if (wc != -4) {
		true_direction = wc.winddirection;
		true_speed = wc.strength;
	}

	init = true;
}

var cx = camerax();
var cy = cameray();
var cxw = cx + camerawidth();
var cyh = cy + cameraheight();
var in_encounter = instance_exists(obj_battlecontroller) || instance_exists(obj_encounterbasic);
var strength = 2;
var dir = leaves_direction;

if (wc != -4) {
	true_winddir = scr_approach(true_winddir, wc.winddirection, 24);
	true_windspeed = scr_approach(true_windspeed, wc.strength, 0.05);
	dir = true_winddir;
	strength = lerp(1, 6, max(0, true_windspeed - 1));
}

for (var i = 0; i < array_length(leaves); i++) {
	var leaf = leaves[i];

	if (in_encounter)
		leaf.image_alpha -= 0.1;
	else
		leaf.image_alpha += 0.1;

	leaf.image_alpha = clamp01(leaf.image_alpha);

	if (global.pause_plat) {
		if (leaf != leafling_petal) {
			leaf.speed = 0;
			leaf.depth = 5000;
		}
	} else {
		if (leaf != leafling_petal && con < 99 && leaf.con != 99) {
			leaf.speed = leaves_speed * strength;
			leaf.direction = dir + leaf.direction_offset;

			if (leaf.direction < 90)
				leaf.direction = lerp(leaf.direction, -90, 0.1 * (6 - strength));
			else
				leaf.direction = lerp(leaf.direction, 270, 0.1 * (6 - strength));

			leaf.image_speed = 0.125 + ((strength - 1) * 0.25);
		}

		leaf.depth = 4400;
	}

	if (con < 99 && !global.pause_plat) {
		var looped = false;

		if (leaf.x < (cx - 80)) {
			leaf.x += (cxw - cx) + 100;
			var correction = sign(leaf.xoffset) * min(10, abs(leaf.xoffset));
			leaf.xoffset -= correction;
			leaf.x -= correction;
			looped = true;
		}

		if (leaf != leafling_petal && leaf.y < (cy - 80)) {
			leaf.y += (cyh - cy) + 100;
			looped = true;
			var correction = sign(leaf.yoffset) * min(10, abs(leaf.yoffset));
			leaf.yoffset -= correction;
			leaf.y -= correction;
		}

		if (leaf.x > (cxw + 80)) {
			leaf.x -= (cxw - cx) + 100;
			looped = true;
			var correction = sign(leaf.xoffset) * min(10, abs(leaf.xoffset));
			leaf.xoffset -= correction;
			leaf.x -= correction;
		}

		if (leaf != leafling_petal && leaf.y > (cyh + 80)) {
			leaf.y -= (cyh - cy) + 100;
			looped = true;
			var correction = sign(leaf.yoffset) * min(10, abs(leaf.yoffset));
			leaf.yoffset -= correction;
			leaf.y -= correction;
		}

		if (looped && can_spawn_leafling) {
			if (i_ex(obj_plat_player) && con == 0 && is_weak_leafling && !no_leafling) {
				if (leaf == weak_leafling_petal)
					restore_normal_leaf(leaf);
				else if (weak_leafling_petal == -4 && leaf.y < obj_plat_player.y && random(1) > 0.3)
					make_weak_leafling(leaf);
			}

			if (!i_ex(obj_plat_player) && leaf == leafling_petal) {
				restore_normal_leaf(leaf);
				con = 0;
			}
		}

		if (leafling_petal == leaf && !leafling_chase) {
			restore_normal_leaf(leaf);
			leafling_petal = -4;
			con = 0;
		}
	} else if (!global.pause_plat) {
		leaf.timer++;
		leaf.petalstorm.active = leaf.timer < 120;
		leaf.petalstorm.x = leaf.x + (0.5 * leaf.sprite_width);
		leaf.petalstorm.y = leaf.y + leaf.sprite_height;

		if (leaf.timer > 0) {
			if (floor(leaf.timer) == 1)
				scr_vfx_windboost(90, 8);

			leaf.gravity_direction = 90;
			leaf.gravity = leaf.target_scale * 0.3;
		}

		leaf.image_xscale = leaf.target_scale * sin(leaf.timer / 2);
		leaf.image_yscale = 2;
	}
}

if (leafling_chase && scr_trigcheck_ext("noleafling", 912)) {
	leafling_chase = false;

	with (leafling_petal) {
		with (instance_create(x, y, obj_marker_fancy)) {
			scr_spritematch(other);
			gravity = 1;
			gravity_direction = 90;
			hspeed = other.hspeed;
			vspeed = other.vspeed;
			friction = 0.5;
			scr_doom(self, 120);

			step_func = function() {
				image_alpha -= 0.05;
				image_xscale = scr_approach(image_xscale, 2, 0.1);
				image_blend = merge_color(image_blend, c_white, 0.1);
			};

			scr_plat_make_pauseable(self);
		}
	}
}

var no_leafling_real = no_leafling || is_weak_leafling;

if (global.interact == 0 && !global.pause_plat && con == 0 && !no_leafling_real && scr_trigcheck_ext("leafling", 912) && instance_exists(obj_plat_player) && !obj_plat_player.fallen_in_pit) {
	for (var i = 0; i < array_length(leaves); i++) {
		var l = leaves[i];

		if (l.y < (obj_plat_player.y - 10) && l.y > (obj_plat_player.y - 180) && l.x > (obj_plat_player.x + 140)) {
			var d = point_distance(l.x, l.y, obj_plat_player.x, obj_plat_player.y);

			if (d > 40 && d < 420) {
				con = 1;
				timer = 0;
				l.sprite_index = choose(spr_bush_leaf_big, spr_bush_leaf2_big, spr_bush_leaf3_big);

				repeat (8) {
					var mrkr = instance_create(l.x + random_range(-200, 200), l.y + random_range(-200, 200), obj_marker_fancy);

					with (mrkr) {
						sprite_index = choose(spr_bush_leaf_big, spr_bush_leaf2_big, spr_bush_leaf3_big);
						direction = random_range(0, 360);
						speed = 5;
						image_alpha = 0;
						scr_lerpvar("image_alpha", 0, 1, 15);
						timer = 0;
						_target = l;
						scr_darksize();
						depth = l.depth;

						step_func = function() {
							timer++;

							if (!i_ex(_target) || timer >= 25) {
								image_alpha -= 0.1;

								if (image_alpha <= 0)
									instance_destroy();
							} else {
								x += lerp(0, _target.x - x, timer / 75);
								y += lerp(0, _target.y - y, timer / 75);
							}
						};
					}
				}

				leafling_petal = l;
				l.is_leafling = true;
				l.speed = 0;
				l.drawoffscreen = 0;
				l.drawsiner = 0;
				l.dodraw = 1;
				l.con = 0;
				l.speedstoragex = 0;
				l.speedstoragey = 0;
				leafling_chase = true;
				snd_play(snd_b);
				var targalarm = 8;
				var excl = instance_create(l.x, l.y - (0.5 * sprite_height) - 40, obj_excblcon);
				excl.alarm[0] = targalarm;
				l.sprite_index = spr_leafling_spin;
				l.paused_spr = 8280;
				l.scale = 0.2;
				l.image_xscale = 0.2;
				l.image_yscale = 0.2;
				scr_lerpvar_instance(l, "image_xscale", 0.2, 2, 25, 3, "out");
				scr_lerpvar_instance(l, "image_yscale", 0.2, 2, 25, 3, "out");
				scr_lerpvar_instance(l, "scale", 0.2, 2, 25, 3, "out");
				break;
			}
		}
	}
}

var accel = 0.5;

if (con == 1 && i_ex(obj_plat_player)) {
	if (obj_plat_player.fallen_in_pit > 0)
		accel = 0.25;

	if (!global.pause_plat)
		timer++;

	if (timer >= 25) {
		with (leafling_petal) {
			if (global.pause_plat) {
				if (speedstoragex == -999) {
					speedstoragex = hspeed;
					speedstoragey = vspeed;
				}

				hspeed = 0;
				vspeed = 0;
				break;
			} else if (speedstoragex != -999) {
				hspeed = speedstoragex;
				vspeed = speedstoragey;
				scr_delay_var("hspeed", hspeed, 1);
				scr_delay_var("vspeed", vspeed, 1);
				speedstoragex = -999;
				speedstoragey = -999;
			}

			if (x < obj_plat_player.x) {
				if (hspeed < 0)
					hspeed += (accel * 2.5);
				else
					hspeed += accel;
			} else if (hspeed > 0) {
				hspeed -= (accel * 2.5);
			} else {
				hspeed -= accel;
			}

			if (y < obj_plat_player.y) {
				if (vspeed < 0)
					vspeed += (accel * 2.5);
				else
					vspeed += accel;
			} else if (vspeed > 0) {
				vspeed -= (accel * 2.5);
			} else {
				vspeed -= accel;
			}

			hspeed = clamp(hspeed, -16, 16);
			vspeed = clamp(vspeed, -16, 16);
			var s = 1;

			if (x > obj_plat_player.x)
				s = -1;

			image_yscale = scale;
			image_xscale = s * scale * sin(x / 24);

			if (con == 1)
				scr_afterimage().depth = depth + 1;

			if (con == 0 && place_meeting(x, y, obj_plat_hbx)) {
				con = 1;
				hspeed = -s * max(abs(hspeed * 4), 12);
				scr_delay_var("con", 0, 8);
				snd_play(snd_wing, 0.9, 0.6);
				scr_make_ripple(x, y - (0.5 * sprite_height), 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
			}

			if (global.interact == 0) {
				if (place_meeting(x, y, obj_plat_player) && obj_plat_player.fallen_in_pit == 0 && obj_plat_player.x < (room_width - 60) && obj_plat_player.x > 60) {
					touchsprite = spr_leafling_hurt;
					myencounter = 201;
					whichmonster = 0;
					image_xscale = 2;
					global.flag[1473] = 1;
					sprite_index = spr_leafling_idle2;
					x -= (0.5 * sprite_width);
					y -= sprite_height;
					scr_plat_encounter(self, 1473);
					array_delete(other.leaves, idx, 1);
					instance_destroy();
					other.leafling_petal = -4;
					other.con = 2;
				}
			}
		}
	}
}

with (weak_leafling_petal) {
	image_blend = c_white;
	image_yscale = 2;
	image_xscale = 2 * sin(x / 24);

	if (con == 0 && place_meeting(x, y, obj_plat_hbx) && instance_exists(obj_plat_player)) {
		con = 1;
		visible = 0;
		snd_play(snd_wing, 0.9, 0.6);
		scr_make_ripple(x, y - (0.5 * sprite_height), 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
		con = 99;
		var delay = 15;
		scr_delay_var("con", 100, delay);

		with (instance_create_depth(x, y, depth, obj_marker_fancy)) {
			scr_spritematch(other);
			visible = 1;
			image_blend = other.image_blend;
			other.marker = self;
			var offx = random_range(60, 90) * obj_plat_player.image_xscale;
			var offy = random_range(-20, 20);
			scr_lerpvar("x", x, x + offx, delay, 3, "out");
			scr_lerpvar("y", y, y + offy, delay, 3, "out");

			step_func = function() {
				with (scr_afterimage()) {
					depth = other.depth + 1;
					image_alpha = 0.3;
				}

				image_yscale = 2;
				image_xscale = 2 * sin(x / 24);
			};
		}
	}

	if (con == 100) {
		xoffset += (marker.x - x);
		yoffset += (marker.y - y);
		x = marker.x;
		y = marker.y;

		with (marker)
			instance_destroy();

		visible = 1;
		con = 0;
	}

	if (global.interact == 0) {
		if (con == 0 && place_meeting(x, y, obj_plat_player) && obj_plat_player.fallen_in_pit == 0 && obj_plat_player.x < (room_width - 60) && obj_plat_player.x > 60) {
			touchsprite = spr_leafling_hurt;
			myencounter = 201;
			whichmonster = 0;
			global.flag[1473] = 1;
			image_xscale = 2;
			sprite_index = spr_leafling_idle2;
			x -= (0.5 * sprite_width);
			y -= sprite_height;
			depth = 990000;
			scr_plat_encounter(self, 1473);
			array_delete(other.leaves, idx, 1);
			instance_destroy();
			other.leafling_petal = -4;
			other.con = 2;
		}
	}
}
