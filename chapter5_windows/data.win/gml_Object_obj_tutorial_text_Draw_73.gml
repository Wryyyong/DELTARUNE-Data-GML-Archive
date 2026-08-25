if (view_current == 0 && !d_ex()) {
	var camx = camerax();
	var camy = cameray();
	var displayformat = 0;
	var exitstring = stringsetloc("Exit", "obj_tutorial_text_slash_Draw_73_gml_14_0");
	var holdstring = stringsetloc("Hold", "obj_tutorial_text_slash_Draw_73_gml_15_0");
	var resetstring = stringsetloc("Reset", "obj_tutorial_text_slash_Draw_73_gml_16_0");
	var playstring = stringsetloc("Play", "obj_tutorial_text_slash_Draw_73_gml_17_0");
	var playpianostring = stringsetloc("Play Piano", "obj_tutorial_text_slash_Draw_73_gml_18_0");
	var movebookshelf = stringsetloc("Move Bookshelf", "obj_tutorial_text_slash_Draw_73_gml_19_0");
	var movepiano = stringsetloc("Move Piano", "obj_tutorial_text_slash_Draw_73_gml_20_0");
	var shiftstring = stringsetloc("Shift Octave", "obj_tutorial_text_slash_Draw_73_gml_21_0");
	var chargejump = stringsetloc("Charge Jump", "obj_tutorial_text_slash_Draw_73_gml_22_0");
	var waterstring = stringsetloc("Spray Water", "obj_tutorial_text_slash_Draw_73_gml_22_0_b");
	var cutgrassstring = stringsetloc("Cut Grass", "obj_tutorial_text_slash_Draw_73_gml_23_0");
	var switchmodestring = stringsetloc("Switch Mode", "obj_tutorial_text_slash_Draw_73_gml_24_0");
	var jumpstring = stringsetloc("Jump", "obj_tutorial_text_slash_Draw_73_gml_25_0");
	var jumphigherstring = stringsetloc("Jump Higher", "obj_tutorial_text_slash_Draw_73_gml_26_0");
	var attackstring = stringsetloc("Attack", "obj_tutorial_text_slash_Draw_73_gml_27_0");
	var actstring = stringsetloc("Act", "obj_tutorial_text_slash_Draw_73_gml_28_0");
	var confirmactstring = stringsetloc("Confirm Act", "obj_tutorial_text_slash_Draw_73_gml_29_0");
	var movestring = stringsetloc("Move", "obj_tutorial_text_slash_Draw_73_gml_30_0");
	var selectstring = stringsetloc("Select", "obj_tutorial_text_slash_Draw_73_gml_31_0");
	var releasestring = stringsetloc("Release", "obj_tutorial_text_slash_Draw_73_gml_32_0");
	var changeshapestring = stringsetloc("Change shape", "obj_tutorial_text_slash_Draw_73_gml_33_0");
	line[0] = "";
	line[1] = "";
	line[2] = "";
	line[3] = "";
	holdline[0] = false;
	holdline[1] = false;
	holdline[2] = false;
	holdline[3] = false;
	linecount = 2;
	exitline = -1;
	but[0] = 4;
	but[1] = 5;
	but[2] = 6;
	var count = 0;
	canceltimer = 0;

	if (mode == 1) {
		linecount = 3;
		line[0] = playpianostring;
		line[1] = resetstring;
		line[2] = exitstring;
		holdline[1] = true;
		holdline[2] = false;
		but[0] = 4;
		but[1] = 6;
		but[2] = 5;
		exitline = 2;
		holdvalue[1] = 0;
		holdvalueLimit[1] = 15;
	}

	if (mode == 2) {
		linecount = 2;
		line[0] = waterstring;
		line[1] = switchmodestring;
		holdline[0] = true;
		holdline[1] = false;
		but[0] = 4;
		but[1] = 6;
		exitline = 2;
	}

	if (mode == 3) {
		linecount = 2;
		line[0] = cutgrassstring;
		line[1] = switchmodestring;
		holdline[0] = true;
		holdline[1] = false;
		but[0] = 4;
		but[1] = 6;
		exitline = 2;
	}

	if (mode == 4 || mode == 5) {
		linecount = mode - 3;
		line[0] = jumpstring;
		line[1] = jumphigherstring;
		holdline[0] = false;
		holdline[1] = true;
		but[0] = 5;
		but[1] = 5;
		nudge = 0;

		with (obj_dialoguer_plat) {
			if (side == 1)
				other.nudge = 1;
		}

		with (obj_plat_player) {
			if (targetmode)
				exit;
		}
	}

	if (mode == 6) {
		linecount = 1;
		line[0] = actstring;
		holdline[0] = false;
		but[0] = 6;
		but[1] = 6;
		nudge = 0;

		with (obj_dialoguer_plat) {
			if (side == 1)
				other.nudge = 1;
		}

		with (obj_plat_player) {
			if (targetmode) {
				other.nudge = obj_plat_foreground_writer.side != obj_plat_foreground_writer.evade;
				other.linecount = 1;
				other.line[0] = confirmactstring;
				other.holdline[0] = 2;
			}
		}
	}

	if (mode == 7) {
		linecount = 1;
		line[0] = attackstring;
		but[0] = 4;
		nudge = 0;

		with (obj_dialoguer_plat) {
			if (side == 1)
				other.nudge = 1;
		}

		with (obj_plat_player) {
			if (targetmode)
				exit;
		}
	}

	if (mode == 8) {
		line[0] = chargejump;
		holdline[0] = true;
		linecount = 1;
	}

	if (i_ex(obj_dw_church_organ)) {
		linecount = 3;
		line[0] = playstring;
		line[1] = shiftstring;
		line[2] = exitstring;
		but[0] = 4;
		but[1] = 6;
		but[2] = 5;
		exitline = 2;

		with (obj_dw_church_organ) {
			other.canceltimer = endtimer;
			other.canceltime = endtime;
		}
	}

	if (i_ex(obj_dw_castle_church_climb)) {
		linecount = 1;
		line[0] = exitstring;
		exitline = 0;
		but[0] = 5;
		canceltimer = obj_dw_castle_church_climb.canceltimer;
		canceltime = 30;
	}

	if (instance_exists(obj_shadowplatform_interactable)) {
		linecount = 3;
		line[0] = changeshapestring;
		line[1] = resetstring;
		line[2] = exitstring;
		holdline[0] = false;
		holdline[1] = true;
		holdline[2] = true;
		but[0] = 4;
		but[1] = 6;
		but[2] = 5;
		exitline = 2;
		holdvalue[1] = 0;
		holdvalueLimit[1] = 10;
		holdvalue[2] = 0;
		holdvalueLimit[2] = 10;

		with (obj_shadowplatform_interactable) {
			if (con == 1) {
				other.canceltimer = btimer;
				other.canceltime = bmax;
				other.holdvalue[1] = ctimer;
				other.holdvalueLimit[1] = cmax;
			}
		}
	}

	if (instructionLerp > 0 || active) {
		if (instructionLerp < 1 && active)
			instructionLerp += 0.1;
		else if (!active)
			instructionLerp -= 0.1;

		var _easedLerp = scr_ease_out(instructionLerp, 3);
		scr_84_set_draw_font("mainbig");
		draw_set_color(c_white);
		draw_set_halign(fa_right);
		var space = 28;
		var margin = 20;
		var yloc = 480 - (space * linecount) - margin;

		if (nudge == 1)
			yloc -= 100;

		var reddening = clamp(canceltimer / canceltime, 0, 1);
		var redcol = merge_color(c_white, c_red, reddening);
		var butmarg = -12;
		var gamepad = false;

		if (global.is_console || obj_gamecontroller.gamepad_active)
			gamepad = true;

		if (displayformat == 0) {
			var xloc = (camx + 640 + 100) - margin - (_easedLerp * 100);

			if (gamepad) {
				for (var i = 0; i < linecount; i++) {
					var buttspr = scr_getbuttonsprite(global.input_g[but[i]], false);
					var butoffset = 4;
					draw_set_color(c_white);

					if (i != exitline) {
						var fullline = " : " + line[i];
						scr_84_draw_text_outline(xloc, camy + yloc + (space * i), fullline);
						var butxpos = (xloc - string_width(" : " + line[i]) - sprite_get_width(buttspr)) + butmarg;
						draw_sprite_ext(buttspr, 0, butxpos, camy + yloc + (space * i) + butoffset, 2, 2, 0, c_white, 1);
						var hs = holdstring;

						if (holdline[i] == 2)
							hs = releasestring;

						if (holdline[i])
							scr_84_draw_text_outline(butxpos, camy + yloc + (space * i), hs + " ");

						if (holdvalueLimit[i] != -1) {
							var spritexpos = butxpos - string_width(hs + " ") - 28 - 6;
							var spriteypos = camy + yloc + (space * i) + 3;
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((holdvalue[i] / holdvalueLimit[i]) * 29), spritexpos, spriteypos, 2, 2, 0, c_white, holdvalue[i] / 8);
						}
					} else {
						draw_set_color(redcol);
						var fullline = " : " + line[i];
						var butxpos = (xloc - string_width(fullline) - sprite_get_width(buttspr)) + butmarg;
						draw_set_halign(fa_right);
						scr_84_draw_text_outline(butxpos - 4, camy + yloc + (space * i), holdstring);
						draw_sprite_ext(buttspr, 0, butxpos, camy + yloc + (space * i) + butoffset, 2, 2, 0, redcol, 1);
						scr_84_draw_text_outline(xloc, camy + yloc + (space * i), fullline);
						draw_set_color(c_white);
						var spritexpos = scr_even((butxpos - 4 - 28 - 1 - string_width(holdstring)) + (butmarg / 2));
						var spriteypos = camy + yloc + (space * i) + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);
					}
				}

				draw_set_color(c_white);
			} else {
				for (var i = 0; i < linecount; i++) {
					var hold = holdline[i];
					var holdstr = "";
					var hs = holdstring;

					if (holdline[i] == 2)
						hs = releasestring;

					if (hold)
						holdstr = hs + " ";

					var fullline = holdstr + scr_get_input_name(but[i]) + " : " + line[i];

					if (exitline == i) {
						fullline = hs + " " + scr_get_input_name(but[i]) + " : " + line[i];
						var spritexpos = (camx + 720) - (_easedLerp * 100) - round(string_width(fullline)) - 28 - 8;
						var spriteypos = camy + yloc + (space * i) + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);

						draw_set_color(redcol);
					}

					scr_84_draw_text_outline(xloc, camy + yloc + (space * i), fullline);

					if (holdvalueLimit[i] != -1) {
						var spritexpos = (camx + 720) - (_easedLerp * 100) - round(string_width(fullline)) - 28 - 8;
						var spriteypos = camy + yloc + (space * i) + 3;
						draw_sprite_ext(spr_quiz_hud_timer, 28 - ((holdvalue[i] / holdvalueLimit[i]) * 29), spritexpos, spriteypos, 2, 2, 0, c_white, holdvalue[i] / 8);
					}

					draw_set_color(c_white);
				}
			}

			draw_set_halign(fa_left);
		}

		if (displayformat == 1) {
			if (linecount >= 1) {
				butmarg = 2;
				var i = 0;
				var xloc = ((camx + margin) - 100) + (_easedLerp * 100);
				yloc = ((camy + 480) - (space * 2) - margin) + 2;

				if (gamepad) {
					var buttspr = scr_getbuttonsprite(global.input_g[but[i]], false);
					var butoffset = 4;
					draw_set_halign(fa_left);

					if (i != exitline) {
						var fullline = " : " + line[i];

						if (holdline[i]) {
							var hs = holdstring;

							if (holdline[i] == 2)
								hs = releasestring;

							scr_84_draw_text_outline(xloc, yloc + (space * i), hs + " ");
							xloc += string_width(hs + " ");
						}

						draw_sprite_ext(buttspr, 0, xloc, yloc + butoffset, 2, 2, 0, c_white, 1);
						xloc += ((sprite_get_width(buttspr) * 2) + butmarg);
						scr_84_draw_text_outline(xloc, yloc, fullline);
					} else {
						draw_set_color(redcol);
						var fullline = " : " + line[i];

						if (holdline[i]) {
							var hs = holdstring;

							if (holdline[i] == 2)
								hs = releasestring;

							scr_84_draw_text_outline(xloc, yloc + (space * i), hs + " ");
							xloc += string_width(hs + " ");
						}

						draw_sprite_ext(buttspr, 0, xloc, yloc + butoffset, 2, 2, 0, c_white, 1);
						xloc += ((sprite_get_width(buttspr) * 2) + butmarg);
						scr_84_draw_text_outline(xloc, yloc, fullline);
						draw_set_color(-1);
						var spritexpos = xloc + round(string_width(fullline)) + 6;
						var spriteypos = yloc + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);
					}
				} else {
					var hold = holdline[i];
					var holdstr = "";
					var hs = holdstring;

					if (holdline[i] == 2)
						hs = releasestring;

					if (hold)
						holdstr = hs + " ";

					var fullline = holdstr + scr_get_input_name(but[i]) + " : " + line[i];

					if (exitline == i) {
						fullline = hs + " " + scr_get_input_name(but[i]) + " : " + line[i];
						var spritexpos = xloc + round(string_width(fullline)) + 4;
						var spriteypos = yloc + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);

						draw_set_color(redcol);
					}

					draw_set_halign(fa_left);
					scr_84_draw_text_outline(xloc, yloc, fullline);
					draw_set_halign(fa_right);
					draw_set_color(c_white);
				}
			}

			if (linecount >= 2) {
				butmarg = -12;
				draw_set_halign(fa_right);
				yloc = ((camy + 480) - (space * 2) - margin) + 2;
				var i = 1;
				var xloc = (camx + 640 + 100) - margin - (_easedLerp * 100);

				if (gamepad) {
					var buttspr = scr_getbuttonsprite(global.input_g[but[i]], false);
					var butoffset = 4;
					draw_set_color(c_white);

					if (i != exitline) {
						var fullline = " : " + line[i];
						scr_84_draw_text_outline(xloc, yloc, fullline);
						var butxpos = (xloc - string_width(" : " + line[i]) - sprite_get_width(buttspr)) + butmarg;
						draw_sprite_ext(buttspr, 0, butxpos, yloc + butoffset, 2, 2, 0, c_white, 1);
						var hs = holdstring;

						if (holdline[i] == 2)
							hs = releasestring;

						if (holdline[i])
							scr_84_draw_text_outline(butxpos, yloc, hs + " ");
					} else {
						draw_set_color(redcol);
						var fullline = " : " + line[i];
						var butxpos = (xloc - string_width(fullline) - sprite_get_width(buttspr)) + butmarg;
						draw_set_halign(fa_right);
						scr_84_draw_text_outline(butxpos - 4, yloc, holdstring);
						draw_sprite_ext(buttspr, 0, butxpos, yloc + butoffset, 2, 2, 0, redcol, 1);
						scr_84_draw_text_outline(xloc, yloc, fullline);
						draw_set_color(c_white);
						var hs = holdstring;

						if (holdline[i] == 2)
							hs = releasestring;

						var spritexpos = (butxpos - string_width(hs) - (sprite_get_width(spr_quiz_hud_timer) * 2)) + butmarg + 2;
						var spriteypos = yloc + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);
					}

					draw_set_color(c_white);
				} else {
					var hold = holdline[i];
					var hs = holdstring;

					if (holdline[i] == 2)
						hs = releasestring;

					var holdstr = "";

					if (hold)
						holdstr = hs + " ";

					var fullline = holdstr + scr_get_input_name(but[i]) + " : " + line[i];

					if (exitline == i) {
						fullline = hs + " " + scr_get_input_name(but[i]) + " : " + line[i];
						var spritexpos = xloc - (sprite_get_width(spr_quiz_hud_timer) * 2) - round(string_width(fullline)) - 4;
						var spriteypos = yloc + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);

						draw_set_color(redcol);
					}

					scr_84_draw_text_outline(xloc, yloc, fullline);
					draw_set_color(c_white);
				}

				draw_set_halign(fa_left);
			}

			if (linecount >= 3) {
				var i = 2;
				var xloc = camx + 320;
				butmarg = 2;
				yloc = (((camy + 480) - (space * 1) - margin) + 2 + 100) - (_easedLerp * 100);

				if (gamepad) {
					var buttspr = scr_getbuttonsprite(global.input_g[but[i]], false);
					var butoffset = 4;
					draw_set_halign(fa_left);

					if (i != exitline) {
						var fullline = " : " + line[i];

						if (holdline[i]) {
							var hs = holdstring;

							if (holdline[i] == 2)
								hs = releasestring;

							xloc -= string_width(hs + " ");
							scr_84_draw_text_outline(xloc, yloc, hs + " ");
							xloc += string_width(hs + " ");
						} else {
							xloc -= (string_width(fullline) - (sprite_get_width(buttspr) * 2));
						}

						draw_sprite_ext(buttspr, 0, xloc, yloc + butoffset, 2, 2, 0, c_white, 1);
						xloc += ((sprite_get_width(buttspr) * 2) + butmarg);
						scr_84_draw_text_outline(xloc, yloc, fullline);
					} else {
						draw_set_color(redcol);
						var fullline = " : " + line[i];
						var hs = holdstring;

						if (holdline[i] == 2)
							hs = releasestring;

						xloc -= round((string_width(hs + " ") + (sprite_get_width(buttspr) * 2) + string_width(fullline)) / 2);
						scr_84_draw_text_outline(xloc, yloc, hs + " ");
						xloc += string_width(hs + " ");
						draw_sprite_ext(buttspr, 0, xloc, yloc + butoffset, 2, 2, 0, c_white, 1);
						xloc += ((sprite_get_width(buttspr) * 2) + butmarg);
						scr_84_draw_text_outline(xloc, yloc, fullline);
						draw_set_color(-1);
						var spritexpos = xloc + round(string_width(fullline)) + 6;
						var spriteypos = yloc + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);
					}
				} else {
					var hold = holdline[i];
					var holdstr = "";
					var hs = holdstring;

					if (holdline[i] == 2)
						hs = releasestring;

					if (hold)
						holdstr = hs + " ";

					var fullline = holdstr + scr_get_input_name(but[i]) + " : " + line[i];

					if (exitline == i) {
						fullline = hs + " " + scr_get_input_name(but[i]) + " : " + line[i];
						xloc -= round(string_width(fullline) / 2);
						var spritexpos = xloc + round(string_width(fullline)) + 4;
						var spriteypos = yloc + 3;

						if (active)
							draw_sprite_ext(spr_quiz_hud_timer, 28 - ((canceltimer / canceltime) * 29), spritexpos, spriteypos, 2, 2, 0, redcol, canceltimer / 8);

						draw_set_color(redcol);
					} else {
						xloc -= round(string_width(fullline) / 2);
					}

					draw_set_halign(fa_left);
					scr_84_draw_text_outline(xloc, yloc, fullline);
					draw_set_halign(fa_right);
					draw_set_color(c_white);
				}
			}
		}
	}
}

draw_set_halign(fa_left);
