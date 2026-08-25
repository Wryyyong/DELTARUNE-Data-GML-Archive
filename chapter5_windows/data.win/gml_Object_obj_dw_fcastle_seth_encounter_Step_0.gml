scr_populatechars();

if (!init) {
	with (obj_parallaxer) {
		ss1 = 0.9;
		ssy1 = 0.9;
		ss2 = 0.7;
		ssy2 = 0.7;
	}

	init = 1;
}

makebeets = function() {
	for (var i = 0; i < array_length(beets); i++) {
		with (beets[i])
			instance_destroy();
	}

	masterbeet = -4;
	beets = [];
	var l = {
		x: 0,
		y: 0
	};
	var count = 12;
	var ral = -4;

	with (obj_caterpillarchara) {
		if (name == "ralsei")
			ral = id;
	}

	l.x = lerp(obj_mainchara.x, ral.x, 0.5);
	l.y = lerp(obj_mainchara.y, ral.y, 0.5);

	for (var i = 0; i < count; i++) {
		var mx = scr_even(l.x + ((lengthdir_x(90, (i / count) * 360) * 7) / 3)) - 26;
		var my = scr_even(l.y + lengthdir_y(90, (i / count) * 360)) - 50;
		var skip = false;

		if (instance_position(mx + 44, my + 130, obj_solidblock))
			skip = true;

		if (instance_position(mx + 44, my + 110, obj_solidblock))
			skip = true;

		if (!skip) {
			var this = scr_marker_ext(mx, my, 7244, 2, 2, 0, undefined, undefined, undefined, 1, undefined, undefined, true);

			with (this) {
				con = 0;
				visible = false;
				timer = 0;
				timertarg = 1 + (array_length(other.beets) * 3);

				step_func = function() {
					if (con == 0) {
						timer++;

						if (timer >= timertarg) {
							timer = 0;
							con = 1;
						}
					}

					if (con == 1) {
						timer++;

						if (timer == 1) {
							snd_stop(snd_wing);
							snd_play(snd_wing);

							with (instance_create(x - 38, y - 18, obj_animation)) {
								sprite_index = spr_poof;
								image_xscale = 2;
								image_yscale = 2;
								image_speed = 0.5;
								depth = other.depth - 1;
							}
						}

						if (timer == 6) {
							visible = true;
							con = 2;
						}
					}
				};
			}

			array_push(beets, this);
		}
	}

	snd_play_delay(snd_japanese_yo_hit1, round(3 * array_length(beets)) + 15, 0.5);
};

if (scr_debug()) {
}

if (con == 0) {
	var trig = 0;

	with (obj_ow_shinobeetle) {
		if (con == 120)
			trig = 1;
	}

	if (trig == 1) {
		con = 1;
		timer = 0;

		with (obj_ow_shinobeetle) {
			snd_play(snd_japanese_yo_hit2, 0.5);
			other.battlemarker = scr_marker_frominstance(id, true);

			with (other.battlemarker) {
				donemoving = false;
				hadtomove = false;
				depth = other.depth;

				if (other.facing == 1)
					image_xscale = 2;

				y += (other.fake_height * 2);
				timer = 0;
				con = 0;
				waittime = 0;

				step_func = function() {
					if (con == 0) {
						timer++;

						if (timer == 1) {
							targx = obj_mainchara.x + 60;
							targy = (obj_mainchara.y - 54) + 4;

							if (i_ex(instance_position(targx + 44, targy + 112, obj_solidblock)) || i_ex(instance_position(targx + 44, targy + 112, obj_solidenemy))) {
								hadtomove = true;
								targx = obj_mainchara.x + 60 + lengthdir_x(60, 135);
								targy = (obj_mainchara.y - 54) + lengthdir_y(60, 135) + 4;
							}

							sprite_index = spr_shinobeetle_flutter;
							image_speed = 0.25;
							waittime = 20;
							scr_jump_to_point(targx, targy, 19, waittime, true);
						}

						if (timer >= (waittime / 2))
							global.facing = 1;

						scr_depth_alt();

						if (timer == (waittime + 1)) {
							donemoving = true;
							snd_play(snd_wing);
							sprite_index = spr_shinobeetle_pose;
							image_index = 0;
							x = targx;
							y = targy;
							con = 1;
						}
					}
				};
			}

			instance_destroy();
		}
	}

	if (scr_trigcheck("sethTrig")) {
		global.interact = 1;
		con = 5;
		timer = 0;
	}
}

if (con == 1) {
	con = 2;
	var sx = (camerax() + 640) - 200;
	var sy = -4;

	for (var i = 0; i < (array_length(sethpoints) - 1); i++) {
		if (sx > sethpoints[i].x) {
			var x1 = sethpoints[i].x;
			var x2 = sethpoints[i + 1].x;
			var t = scr_progress(sx, x1, x2, 0, 1);
			sy = lerp(sethpoints[i].y, sethpoints[i + 1].y, t);
		}
	}

	sethEndPoint = {
		x: sx,
		y: sy
	};
	seth = scr_marker_ext(sethEndPoint.x, sethEndPoint.y, 4412, 2, 2, undefined, 1, undefined, undefined, undefined, undefined, undefined, true);

	with (seth) {
		ystart = y;
		y -= 480;
		gravity = 0.8;
		waittime = scr_returnwait_gravity(id, y, ystart, gravity, vspeed);
		x += 240;
		scr_lerpvar("x", x, xstart, waittime);
		show_debug_message_concat(waittime);
		con = 0;
		timer = 0;

		end_step_func = function() {
			if (con == 0) {
				if (y >= ystart) {
					y = ystart;
					vspeed = 0;
					gravity = 0;
					image_index = 0;
					sprite_index = spr_seth_glasses_shiny;
					snd_play(snd_noise);

					with (instance_create(x + 18, y + 76, obj_animation)) {
						sprite_index = spr_dust1;
						image_xscale = 2;
						image_yscale = 2;
						hspeed = -6;
						friction = 0.4;
						image_speed = 0.5;
						depth = other.depth + 1;
					}

					with (instance_create(x + 46, y + 76, obj_animation)) {
						sprite_index = spr_dust2;
						image_xscale = -2;
						image_yscale = 2;
						hspeed = 6;
						friction = 0.4;
						image_speed = 0.5;
						depth = other.depth + 1;
					}

					con = 1;
				}
			}

			if (con == 1) {
				timer++;

				if (timer == 15) {
					image_index = 1;
					snd_play(snd_bell_bounce_short, 0.8, 1.2);

					with (scr_marker_fancy((x + 40) - 4, y + 16 + 2, 4625)) {
						vspeed = -4;
						gravity = 0.3;
						hspeed = 1;
						depth = other.depth - 1;
						scr_size(2, 2);

						step_func = function() {
							image_index += 0.25;

							if (image_index == 3)
								scr_doom(id, 3);

							if (image_index > 2)
								image_alpha *= 0.8;
						};
					}
				}

				if (timer == 30)
					donemoving = true;
			}
		};

		donemoving = false;
	}
}

if (con == 2) {
	if (seth.donemoving == true) {
		seth.image_speed = 0;
		seth.image_index = 0;
	}

	if (seth.donemoving == true && battlemarker.donemoving == true)
		con = 50;
}

if (con == 5) {
	con = 6;
	seth = scr_marker_fromasset(findsprite(spr_seth_panic_jump, "DEBUG_ASSETS", undefined, undefined), undefined, undefined, true);

	with (seth) {
		snd_play(snd_jump);
		image_speed = 0;
		depth = layer_get_depth("ASSETS_BLOCKOUT");
		endloc = findspriteinfo(spr_seth_glasses_shiny, "DEBUG_ASSETS", undefined, undefined);
		var py = endloc.y;
		endloc.y = obj_mainchara.y - 8;
		show_debug_message_concat(py);
		py = py - endloc.y;
		show_debug_message_concat(py);
		startloc = findspriteinfo(spr_seth_panic_jump, "DEBUG_ASSETS", undefined, undefined);
		startloc.y -= py;
		y = startloc.y;
		targdepth = depth == (100000 - ((endloc.y * 10) + (sprite_height * 10)));
		timer = 0;
		con = 0;
		vsp = -14;
		grav = 1.5;
		movewait = scr_returnwait_gravity(id, startloc.y, endloc.y, grav, vsp) + 1;
		donemoving = false;

		step_func = function() {
			if (con == 0) {
				timer++;
				y += vsp;
				vsp += grav;
				x = lerp(startloc.x, endloc.x, timer / movewait);

				if (timer >= (movewait / 2))
					depth = targdepth;

				if (timer >= movewait || y > endloc.y) {
					y = endloc.y;
					con = 1;
					timer = 0;
					image_index = 0;
					sprite_index = spr_seth_glasses_shiny;
					snd_play(snd_noise);
					scr_depth();

					with (instance_create(x + 18, y + 76, obj_animation)) {
						sprite_index = spr_dust1;
						image_xscale = 2;
						image_yscale = 2;
						hspeed = -6;
						friction = 0.4;
						image_speed = 0.5;
						depth = other.depth + 1;
					}

					with (instance_create(x + 46, y + 76, obj_animation)) {
						sprite_index = spr_dust2;
						image_xscale = -2;
						image_yscale = 2;
						hspeed = 6;
						friction = 0.4;
						image_speed = 0.5;
						depth = other.depth + 1;
					}
				}
			}

			if (con == 1) {
				timer++;

				if (timer == 15) {
					image_index = 1;
					snd_play(snd_bell_bounce_short, 0.8, 1.2);

					with (scr_marker_fancy((x + 40) - 4, y + 16 + 2, 4625)) {
						vspeed = -4;
						gravity = 0.3;
						hspeed = 1;
						depth = other.depth - 1;
						scr_size(2, 2);

						step_func = function() {
							image_index += 0.25;

							if (image_index == 3)
								scr_doom(id, 3);

							if (image_index > 2)
								image_alpha *= 0.8;
						};
					}
				}

				if (timer >= 30)
					donemoving = true;
			}
		};
	}
}

if (con == 6) {
	if (seth.donemoving == true) {
		seth.sprite_index = spr_seth_point;
		seth.image_index = 1;
		scr_miniface_init_flowers();
		scr_speaker("seth");
		msgsetsubloc(0, "~1* Now!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", "obj_dw_fcastle_seth_encounter_slash_Step_0_gml_512_0");
		d_make();
		con = 7;
	}
}

if (con == 7 && !d_ex()) {
	makebeets();
	con = 8;
	timer = 0;
}

if (con == 8) {
	timer++;

	if (timer > 5) {
		var ready = true;

		for (var i = 0; i < array_length(beets); i++) {
			if (beets[i].con != 2)
				ready = false;
		}

		if (ready) {
			battlemarker = [];
			var beetsloc = [];
			var count = array_length(beets);
			array_copy(beetsloc, 0, beets, 0, count);
			mycam = scr_getcam();
			array_sort(beetsloc, function(arg0, arg1, arg2 = {
				x: mycam.x + 474,
				y: mycam.y + 24
			}) {
				arg0.dist = point_distance(arg0.x, arg0.y, arg2.x, arg2.y);
				arg1.dist = point_distance(arg1.x, arg1.y, arg2.x, arg2.y);
				return arg0.dist - arg1.dist;
			});
			array_push(battlemarker, beetsloc[0]);
			array_delete(beetsloc, 0, 1);
			con = 10;
			timer = 0;
		}
	}
}

if (con == 10) {
	timer++;

	if (timer == 30)
		con = 50;
}

if (con == 50) {
	with (obj_ow_shinobeetle)
		instance_destroy();

	seth.depth = 500;

	with (seth) {
		other.seth = scr_marker_frominstance(id);
		instance_destroy();
	}

	seth.depth = 500;

	with (seth) {
		var cam = scr_getcam();
		var loc = {
			x: cam.x + 524,
			y: cam.y + 150
		};
		var transitiontime = 20;
		scr_lerpvar("x", x, loc.x, transitiontime);
		scr_lerpvar("y", y, loc.y, transitiontime);
		xstart = loc.x;
		ystart = loc.y;
		scr_doom(id, transitiontime + 4);
	}

	global.flag[9] = 2;

	if (!is_array(battlemarker)) {
		battlemarker.depth = 500;
		scr_battle(232, false, battlemarker);
	} else {
		battlemarker[0].depth = 501;
		scr_battle(232, false, battlemarker[0]);
	}

	global.flag[9] = 0;
	con = 51;
	global.plot = 450;

	for (var i = 0; i < array_length(beets); i++) {
		with (beets[i])
			scr_doom(id, 99);
	}
}

if (con == 51 && global.interact == 0) {
	with (seth)
		instance_destroy();
}
