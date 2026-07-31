if (con == 3) {
	timer++;

	if (timer == 1) {
		var li = ds_list_create();
		instance_place_list(x, y, 1370, li, false);

		for (var i = 0; i < ds_list_size(li); i++) {
			with (ds_list_find_value(li, i)) {
				if (((other.movedir + 2) % 4) == floor(image_angle / 90)) {
					other.con = -2;
					other.timer = 0;
					other.falldirection = image_angle / 90;
					global.interact = 0;

					if (other.dropflag > 0)
						global.flag[other.dropflag] = scr_set_bitmask_value(global.flag[other.dropflag], other.dropflagbit, 1, 1);

					if (other.falldirection == 2)
						other.depth -= 1000;

					with (other.block)
						instance_destroy();

					with (other.interact)
						instance_destroy();

					exit;
				}
			}
		}

		if (extflag == "kill_on_reentry") {
			if (dropflag > 0)
				global.flag[dropflag] = scr_set_bitmask_value(global.flag[dropflag], dropflagbit, 1, 1);
		}

		ds_list_destroy(li);

		if (!puzzle_mode) {
			var dist = 40;

			if (extflag == "farpush")
				dist = 60;

			var invalid_push = false;

			if (movedir == 1) {
				if (!collision_check(x + 40, y)) {
					scr_lerpvar("x", x, x + dist, 10, 1, "out");
					scr_lerpvar_instance(block, "x", block.x, block.x + dist, 10, 1, "out");
					scr_lerpvar_instance(interact, "x", interact.x, interact.x + dist, 10, 1, "out");
				} else {
					invalid_push = collision_check(x, y - 40) && collision_check(x, y + 40);
				}
			}

			if (movedir == 0) {
				if (!collision_check(x, y + 40)) {
					scr_lerpvar("y", y, y + 40, 10, 1, "out");
					scr_lerpvar_instance(block, "y", block.y, block.y + 40, 10, 1, "out");
					scr_lerpvar_instance(interact, "y", interact.y, interact.y + 40, 10, 1, "out");
				} else {
					invalid_push = collision_check(x - 40, y) && collision_check(x + 40, y);
				}
			}

			if (movedir == 3) {
				if (!collision_check(x - 40, y)) {
					scr_lerpvar("x", x, x - dist, 10, 1, "out");
					scr_lerpvar_instance(block, "x", block.x, block.x - dist, 10, 1, "out");
					scr_lerpvar_instance(interact, "x", interact.x, interact.x - dist, 10, 1, "out");
				} else {
					invalid_push = collision_check(x, y - 40) && collision_check(x, y + 40);
				}
			}

			if (movedir == 2) {
				if (!collision_check(x, y - 40)) {
					scr_lerpvar("y", y, y - 40, 10, 1, "out");
					scr_lerpvar_instance(block, "y", block.y, block.y - 40, 10, 1, "out");
					scr_lerpvar_instance(interact, "y", interact.y, interact.y - 40, 10, 1, "out");
				} else {
					invalid_push = collision_check(x - 40, y) && collision_check(x + 40, y);
				}
			}

			if (invalid_push && antisoftlock_support) {
				invalid_pushes++;

				if (invalid_pushes > 2) {
					with (block)
						instance_destroy();

					with (interact)
						instance_destroy();

					global.interact = 0;
					con = -99999;
					var effect = choose(1, 2, 3);

					if (effect == 1) {
						y += (0.6 * sprite_height);
						image_yscale = 0.2;
						scr_doom(id, 20);
						snd_play(snd_splat);
					} else if (effect == 2) {
						snd_play(snd_wing);

						with (instance_create(x + 20, y, obj_animation)) {
							sprite_index = spr_poof;
							image_xscale = 2;
							image_yscale = 2;
							image_speed = 0.5;
						}

						scr_doom(id, 8);
					} else if (effect == 3) {
						snd_play(snd_jump);
						scr_lerpvar("fake_height", 0, 380, 40);
						scr_doom(id, 40);
					}
				} else {
					scr_shakeobj();
					snd_play(snd_noise);
				}
			} else {
				snd_play(snd_wing);
			}
		} else {
			if (movedir == 2) {
				scr_lerpvar("y", y, y - 60, 20, 1, "out");
				scr_lerpvar_instance(block, "y", block.y, block.y - 60, 20, 1, "out");
				scr_lerpvar_instance(interact, "y", interact.y, interact.y - 60, 20, 1, "out");
			}

			snd_play(snd_wing, 1, 0.3);
		}
	}

	if (timer >= (11 + (10 * puzzle_mode))) {
		con = -1;
		timer = 0;
		global.interact = 0;

		if (puzzle_mode) {
			puzzle_locked = true;
			scr_shakescreen(4);
			image_blend = c_gray;
			snd_play(snd_locker);
		}
	}

	scr_depth(self, -80 + (refl_idx * 0.001));
} else if (con == -2) {
	timer++;

	if (timer == 1) {
		reflection_enabled = false;
		snd_play(snd_fall);

		if (falldirection == 0) {
			vspeed = -12;
			scr_delay_var("depth", 2000000, 3);
			scr_lerpvar("vspeed", vspeed, 2, 11, 2, "out");
		} else if (falldirection == 1) {
			scr_lerpvar("image_angle", image_angle, 25, 35, 1, "in");
			scr_lerpvar("hspeed", hspeed, -8, 3, 3, "out");
			scr_lerpvar("vspeed", vspeed, 25, 35, 2, "in");
		} else if (falldirection == 2) {
			vspeed = 7;
			scr_lerpvar("vspeed", vspeed, 2, 9, 2, "out");
		} else if (falldirection == 3) {
			scr_lerpvar("image_angle", image_angle, -25, 35, 1, "in");
			scr_lerpvar("hspeed", hspeed, 8, 3, 3, "out");
			scr_lerpvar("vspeed", vspeed, 25, 35, 2, "in");
		}

		if (extflag != "secret_fox")
			scr_script_delayed(delayedslam, 90);
	}

	if (extflag == "secret_fox") {
		if (timer == 20) {
			snd_play(snd_wing);

			with (instance_create(x + 20, y, obj_animation)) {
				sprite_index = spr_poof;
				image_xscale = 2;
				image_yscale = 2;
				image_speed = 0.5;
			}

			with (obj_lerpvar) {
				if (target == other.id)
					instance_destroy();
			}

			hspeed = 0;
			vspeed = 0;
		}

		if (timer == 24) {
			sprite_index = spr_dw_garden_fox_run;
			image_speed = 1;
			x += 100;
			y += 80;
			gravity = 0.2;
		}

		if (timer == 60) {
			snd_play(snd_wing);

			with (instance_create(x - 80, y - 100, obj_animation)) {
				sprite_index = spr_poof;
				image_xscale = 2;
				image_yscale = 2;
				image_speed = 0.5;
				depth = 20000;
			}

			with (obj_dw_fcastle_foxhunt)
				collect_fox(4);

			with (obj_dw_fcastle_foxhunt)
				on_terakota_push_off(true);

			scr_doom(self, 4);
		}
	} else {
		if (timer == 4 && (falldirection % 2) == 1)
			scr_lerpvar("hspeed", hspeed, 0, 20, 3, "in");

		if (timer == 10 && (falldirection % 2) == 0)
			scr_lerpvar("vspeed", vspeed, 25, 20, 3, "in");

		if (timer >= 17 && place_meeting(x, y, obj_solidenemy))
			depth = 2000000;

		if (timer == 30) {
			with (obj_dw_fcastle_foxhunt)
				on_terakota_push_off(false);
		}
	}
}

if (attack_pattern == -1) {
	if (extflag == "flank_left" || extflag == "flank_right") {
		if (i_ex(obj_battlecontroller))
			instance_destroy();
	}

	exit;
}

timer += attack_speed;

if (con == 0) {
	if (attack_pattern == 0) {
		if (timer >= 0 && collision_rectangle(bbox_left - 90, bbox_top + 20, bbox_right + 90, bbox_bottom + 180, obj_mainchara, false, true)) {
			con = 1;
			scr_shakeobj();
			timer = 0;
			vspeed = -4;
		}
	} else if (attack_pattern == 1) {
		if (timer >= 45) {
			con = 1;
			scr_shakeobj();
			timer = 0;
		}
	} else if (attack_pattern == 2) {
		with (obj_mainchara) {
			if (point_distance(0.5 * (bbox_left + bbox_right), 0.5 * (bbox_top + bbox_bottom), 0.5 * (other.bbox_left + other.bbox_right), 0.5 * (other.bbox_top + other.bbox_bottom)) < 200) {
				var line = collision_line(mean(other.bbox_left, other.bbox_right), mean(other.bbox_top, other.bbox_bottom), mean(bbox_left, bbox_right), mean(bbox_top, bbox_bottom), obj_solidenemy, false, true);

				if (line == -4) {
					with (other) {
						snd_play(snd_noise, 1, 0.8);
						con = 2;
						timer = -15;
						scr_shakeobj();
						sprite_index = spr_terracotta_overworld_attack;
					}
				}
			}
		}
	}
} else if (con == 1) {
	if (timer == 1) {
		sprite_index = spr_terracotta_overworld_attack;
		image_index++;
	}

	if (timer == 3) {
		image_index++;
		vspeed = 0;
	}

	if (timer == 13)
		image_index++;

	if (timer == 15) {
		image_index++;

		with (collision_rectangle(x + (30 * image_xscale), y + (60 * image_yscale), x + (45 * image_xscale), y + (110 * image_yscale), obj_fusuma_door, false, true))
			destroy();

		vspeed = 6 + (0.5 * move_forward);
		move_forward = 0;
	}

	scr_depth(self, -80 + (refl_idx * 0.001));

	if (timer == 17) {
		image_index++;
		vspeed = 0;
	}

	if (timer == 19)
		image_index++;

	if (image_index >= 3 && image_index <= 6) {
		if (global.interact == 0 && collision_rectangle(x + (30 * image_xscale), y + (60 * image_yscale), x + (45 * image_xscale), y + (110 * image_yscale), obj_mainchara, false, true)) {
			sprite_index = touchsprite;
			scr_plat_encounter(self);
			instance_destroy();
			exit;
		}
	}

	if (timer == 25) {
		image_index = 0;
		scr_shakeobj();

		if (afterdir == 0) {
			con = 0;
			timer = 0;

			if (attack_pattern == 0)
				timer = -60;
		}
	}

	if (timer == 30) {
		var tc = instance_create(x + 28, y, obj_terracotta_overworld);
		tc.pacedir = 1 - afterdir;
		tc.sprite_index = other.sprite_index;
		tc.pacespeed = 12;
		tc.pacespeed_start = 12;
		tc.pacedistance = 999999999;
		tc.image_index = 1;
		instance_destroy();
	}
} else if (con == 2) {
	scr_depth(self, -80 + (refl_idx * 0.001));

	if (fake_height <= 0) {
		if ((i_ex(obj_testoverworldenemy) || global.interact > 0) && timer == 1)
			timer = 0;

		if (timer >= 1) {
			fake_yspeed = 1.5;
			fake_height = 2;
			snd_play(rhythm_battle_kdrum, 0.2, 1);

			with (obj_mainchara) {
				var hdist = (0.5 * (bbox_left + bbox_right)) - (0.5 * (other.bbox_left + other.bbox_right));
				var vdist = (0.5 * (bbox_top + bbox_bottom)) - (0.5 * (other.bbox_top + other.bbox_bottom));

				if (abs(hdist) > abs(vdist)) {
					other.hspeed = 8 * sign(hdist);

					with (other) {
						if (collision_check(x + (hspeed * 5), y, true)) {
							hspeed = 0;

							if (abs(vdist) > 10) {
								vspeed = 8 * sign(vdist);

								if (collision_check(x, y + (vspeed * 5), true))
									vspeed = 0;
							}
						}
					}
				} else {
					other.vspeed = 8 * sign(vdist);

					with (other) {
						if (collision_check(x, y + (vspeed * 5), true)) {
							vspeed = 0;

							if (abs(hdist) > 10) {
								hspeed = 8 * sign(hdist);

								if (collision_check(x + (hspeed * 5), y, true))
									hspeed = 0;
							}
						}
					}
				}
			}

			if (timer == 1) {
			}
		}
	} else {
		fake_height += fake_yspeed;
		fake_yspeed -= 1;

		if (fake_height <= 0) {
			timer = 0;
			fake_height = 0;
			hspeed = 0;
			vspeed = 0;
			scr_vfxsprite(4027, x + (sprite_width / 2) + 60, bbox_bottom - 5, depth + 1, 0.3, undefined, undefined);
			scr_vfxsprite(4027, (x + (sprite_width / 2)) - 30, bbox_bottom - 5, depth + 1, 0.3, undefined, undefined);
		}
	}
}

if (i_ex(obj_battlecontroller)) {
	instance_destroy();
} else if (global.interact == 0 && place_meeting(x, y, obj_mainchara) && !i_ex(obj_testoverworldenemy)) {
	sprite_index = touchsprite;
	var enem = scr_plat_encounter(self, encounterflag);
	enem.x += 20;
	enem.sprite_index = touchsprite;
	instance_destroy();
}
