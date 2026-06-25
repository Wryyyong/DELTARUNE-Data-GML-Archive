if (state < 2 && (plot_on_completion != -1 || flag_on_completion != -1)) {
	var _check = false;

	if (plot_on_completion != -1)
		_check = global.plot >= plot_on_completion;

	if (flag_on_completion != -1)
		_check = scr_flag_get(flag_on_completion) == 1;

	if (_check) {
		state = 2;

		if (takeoff_mode)
			instance_destroy();
	}
}

if (state == 0.5) {
	if (scr_havechar("susie") && scr_havechar("ralsei")) {
		obj_mainchara.cutscene = 1;

		if (introcutscene == 0) {
			scr_flag_set(7, 1);
			introcutscene = 1;
			cutscene_master = scr_cutscene_make();
			scr_maincharacters_actors();

			if (intro_cutscene_variant == 0) {
				var _centerx = (x + (sprite_width / 2)) - 20;
				c_pan_fancy((_centerx - 320) + 17, cameray(), 20);
				c_sel(kr);
				c_walkdirect(_centerx, y + 40, 20);
				c_sel(ra);
				c_walkdirect(_centerx + 60, (y + 40) - 12, 20);
				c_sel(su);
				c_walkdirect(_centerx - 70, (y + 40) - 16, 20);
				c_wait(21);
			}

			if (intro_cutscene_variant == 1) {
				var campos = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_lime);
				c_pan_fancy(campos.x, campos.y, 20);
				var _xx = bbox_left - 20;
				c_sel(ra);
				c_walkdirect(_xx, (y + 40) - 12, 20);
				c_sel(kr);
				c_walkdirect(_xx + 60, y + 40, 20);
				c_sel(su);
				c_walkdirect(_xx - 70, (y + 40) - 16, 20);
				c_wait(21);
			}

			c_sel(kr);
			c_facing("d");
			c_sel(ra);
			c_facing("d");
			c_sel(su);
			c_facing("d");
			c_wait(3);

			if (intro_cutscene_variant == 0) {
			}

			c_actortokris();
			c_actortocaterpillar();
			c_terminatekillactors();
			global.facing = 0;

			with (obj_caterpillarchara) {
				follow = 0;
				fun = 1;
				sprite_index = dsprite;
				image_index = 0;
			}
		}
	} else if (introcutscene == 0) {
		scr_flag_set(7, 1);
		introcutscene = 1;
	}

	timer++;

	if (timer >= 15) {
		timer = 0;
		startuptime--;

		if (startuptime > 0)
			snd_play(snd_coin);
	}

	if (startuptime == 0) {
		start_function();
		state = 1;
		global.interact = 0;
		puzzle_phase = 0;

		if (reuse_switches)
			puzzle_phase = 1;

		failtimer = failtimer_max_frames;

		with (obj_glowtile_new) {
			if (puzzle_id == other.puzzle_id) {
				if (other.reuse_switches) {
					sprite_index = spr_glowtile_off;
					pressed = false;
					active_marker = -1;
					in_phase = puzzle_phase & (1 << (other.puzzle_phase - 1));
				} else {
					in_phase = puzzle_phase == other.puzzle_phase;
				}

				if (in_phase)
					sprite_index = spr_glowtile_step;
				else
					sprite_index = spr_glowtile_off;
			}
		}

		image_index = 0;
		snd_play(snd_noise);
	}
}

if (state == 1) {
	var _all_pressed = true;

	with (obj_glowtile_new) {
		if (puzzle_id == other.puzzle_id && in_phase && !pressed)
			_all_pressed = false;
	}

	if (stepsound_play) {
		snd_play(snd_step1);
		stepsound_play = false;
	}

	if (_all_pressed) {
		puzzle_phase++;
		snd_play(snd_break1);

		with (obj_glowtile_new) {
			if (puzzle_id == other.puzzle_id) {
				if (other.reuse_switches) {
					sprite_index = spr_glowtile_off;
					pressed = false;
					active_marker = -1;
					in_phase = puzzle_phase & (1 << (other.puzzle_phase - 1));
				} else {
					in_phase = puzzle_phase == other.puzzle_phase;
				}

				currentphase = other.puzzle_phase;

				if (in_phase)
					sprite_index = spr_glowtile_step;
				else
					sprite_index = spr_glowtile_off;
			}
		}

		with (obj_marker_z) {
			if (variable_instance_exists(id, "stepper")) {
				xstart = x;
				ystart = y;
				var _nolongerneeded = true;

				with (obj_glowtile_new) {
					if (in_phase && puzzle_id == other.puzzle_id && other.name == ("attract_" + attract))
						_nolongerneeded = false;
				}

				returnmode = _nolongerneeded;
			}
		}

		if (puzzle_phase >= puzzle_win_phase) {
			showfinaltime = 90;

			if (takeoff_mode)
				scr_doom(id, 120);

			state = 2;
			global.interact = 1;
			alarm[0] = 30;
			bonus_alpha = 0;
			bonus_time = 0;
			snd_play(snd_won);

			with (obj_timerbonus)
				instance_destroy();

			if (plot_on_completion != -1)
				global.plot = plot_on_completion;

			with (obj_floorcolour)
				on = false;

			solve_function();
			end_function();
			scr_pan_to_obj(obj_mainchara, 30);
		} else {
			var _bonus = phase_time_bonuses[puzzle_phase];

			if (_bonus > 0) {
				bonus_alpha = 1;
				bonus_time = _bonus / 30;
				bonus_delay = bonus_delay_amount_frames;
			}

			failtimer += _bonus;
		}
	}
}

if (state == 1) {
	if (bonus_delay > 0)
		bonus_delay--;
	else
		failtimer--;

	if (failtimer <= 0) {
		end_function();

		if (!override_pan)
			scr_pan_to_obj(obj_mainchara, 30);
		else
			override_pan = false;

		global.interact = 1;
		alarm[0] = 30;
		failtimer = 0;
		state = 0;
		introcutscene = 0;
		puzzle_phase = 0;

		with (obj_floorcolour)
			on = false;

		snd_play(snd_noise);

		with (obj_glowtile_new) {
			if (puzzle_id == other.puzzle_id) {
				in_phase = false;
				sprite_index = spr_glowtile_off;
			}
		}

		with (obj_marker_z) {
			if (variable_instance_exists(id, "stepper"))
				returnmode = true;
		}

		failcount++;
	}
}

with (obj_marker_z) {
	if (!movedthisframe) {
		movedthisframe = true;

		if (variable_instance_exists(id, "stepper")) {
			if (returnmode) {
				tx = mycaterpillar.x;
				ty = mycaterpillar.y;
			}

			if (x == tx && y == ty) {
				if (returnmode == true) {
					with (mycaterpillar)
						image_alpha = 1;

					scr_caterpillar_interpolate("all");
					instance_destroy();
				}

				walktimer = 0;
			} else {
				dir = point_direction(x, y, tx, ty);

				if (readytogo >= 15) {
					x = scr_approach(x, tx, abs(lengthdir_x(walkspeed, dir)));
					y = scr_approach(y, ty, abs(lengthdir_y(walkspeed, dir)));
					walktimer += 3;
				}
			}

			if (walktimer >= 40)
				walktimer -= 40;

			if (walktimer < 10)
				image_index = 0;

			if (walktimer >= 10)
				image_index = 1;

			if (walktimer >= 20)
				image_index = 2;

			if (walktimer >= 30)
				image_index = 3;

			var _face = (dir + 45) div 90;

			if (_face == 0 || _face == 4)
				sprite_index = rsprite;

			if (_face == 1)
				sprite_index = usprite;

			if (_face == 2)
				sprite_index = lsprite;

			if (_face == 3)
				sprite_index = dsprite;

			if (jumping) {
				var _fulldistance = point_distance(xstart, ystart, tx, ty);
				var _height = _fulldistance * 0.25;
				var _remainingdistance = point_distance(x, y, tx, ty);
				var _percentleft = 0;

				if (_remainingdistance > 0)
					_percentleft = _remainingdistance / _fulldistance;

				z = -(sin(_percentleft * pi) * _height);
			} else {
				z = 0;
			}

			scr_depth();
		}
	}
}

if (follow_mode) {
	if (state == 1) {
		var _cx = camerax() + 530;
		var _cy = cameray() + 70;
		x += ((_cx - x) / 6);
		y += ((_cy - y) / 6);
		show_debug_message("timer: " + string(x) + "," + string(y));
		scr_depth();
	} else {
		if (x != xstart || y != ystart) {
			stillflying = true;
			x += ((xstart - x) / 8);
			y += ((ystart - y) / 8);

			if (abs(x - xstart) < 0.1)
				x = xstart;

			if (abs(y - ystart) < 0.1)
				y = ystart;

			scr_depth();
		}

		stillflying = false;
	}
}

if (state == 2 && takeoff_mode) {
	gravity_direction = 90;
	gravity = 0.1;
	friction = 0;
	x = xstart + random_range(-2, 2);
}

if (cutscene_mode != 0 && failtimer > 0)
	failtimer--;
