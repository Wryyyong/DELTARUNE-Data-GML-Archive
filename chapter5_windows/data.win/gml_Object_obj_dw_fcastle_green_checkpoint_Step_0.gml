if (!init) {
	init = true;

	with (obj_shortcut_door)
		reflect_jump_y = -6;

	with (obj_castlereflect_manager) {
		add_reflection(other.table);
		add_reflection(other.greennpc.marker);
		add_reflection(1203);
		substitute_sprite(4258, 1153);
	}
}

if (con == 0) {
	var _trig = false;

	with (trig) {
		if (place_meeting(x, y, obj_mainchara))
			_trig = true;
	}

	if (_trig) {
		global.interact = 1;
		con = 1;
	}
}

if (con == 1) {
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var su1 = su_actor;
	var ra1 = ra_actor;
	green = scr_marker_fromasset(findsprite(spr_enemy_green_walk_right, "CUT", #DAFF00));

	with (green) {
		image_blend = c_black;
		image_speed = 0;
		image_index = 0;
		scr_depth();
	}

	with (obj_castlereflect_manager)
		add_reflection(other.green);

	var su2 = findspriteinfo(spr_susie_walk_up_dw, "CUT");
	var ra2 = findspriteinfo(spr_ralsei_walk_up, "CUT");
	var kr2 = findspriteinfo(spr_krisu_dark, "CUT");
	var krmaxy = findspriteinfo(spr_markerAny, "CUT").y;

	if (kr1.y < krmaxy)
		kr1.y = krmaxy;

	var kra = {
		x: kr2.x,
		y: kr1.y
	};
	var raa = {
		x: ra2.x,
		y: kr1.y - 12
	};
	var sua = {
		x: su2.x,
		y: kr1.y - 16
	};

	if (kr2.y < kra.y)
		kr2.y = kra.y;

	if (ra2.y < raa.y)
		ra2.y = raa.y;

	if (su2.y < sua.y)
		su2.y = sua.y;

	var walkspeed = 4;

	if (button2_h())
		walkspeed = 6;

	var krwait1 = scr_returnwait_instance(kr1, kra, walkspeed);
	var suwait1 = scr_returnwait_instance(su1, sua, walkspeed);
	var rawait1 = scr_returnwait_instance(ra1, raa, walkspeed);
	var dawait1 = round((krwait1 + suwait1 + rawait1) / 3);
	c_sel(kr);
	c_walkto(kra, dawait1, "r");
	c_sel(su);
	c_walkto(sua, dawait1, "r");
	c_sel(ra);
	c_walkto(raa, dawait1, "r");
	c_wait(dawait1 - 6);
	var transitiontime = 20;
	c_customfunc(function() {
		with (green) {
			ready = false;
			var transitiontime = 20;
			scr_lerp_imageblend(id, c_black, c_white, transitiontime, 1, "out");
			var loc = findspriteinfo(spr_enemy_green_walk_right, "CUT", #BC2DFF, undefined);
			scr_lerpvar("y", y, loc.y, transitiontime);
			image_speed = 0.125;
			delay_function(function() {
				image_speed = 0;
				image_index = 0;
				ready = true;
			}, transitiontime);
		}
	});
	c_wait(8);
	c_snd_play(snd_wing);
	c_sel(kr);
	c_facing("u");
	c_autowalk(false);
	c_autofacing(false);
	c_lerp_var_instance(kr_actor, "y", kra.y, kr2.y, 8, 1, "out");
	c_sel(su);
	c_sprite_set(ra, 563);
	c_autowalk(false);
	c_autofacing(false);
	c_lerp_var_instance(su_actor, "y", sua.y, su2.y, 8, 1, "out");
	c_shakeobj();
	c_sel(ra);
	c_sprite_set(su, 624);
	c_autowalk(false);
	c_autofacing(false);
	c_lerp_var_instance(ra_actor, "y", raa.y, ra2.y, 8, 1, "out");
	c_shakeobj();
	c_wait_if(green, "ready", "=", true);
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\EZ* Green.../", "obj_dw_fcastle_green_checkpoint_slash_Step_0_gml_115_0");
	c_msgsprite(su, 592, 0, 0);
	c_msgsprite(ra, 536, 0, 0);
	c_facenext("ralsei", "C");
	c_msgnextloc("\\EC* What..^1. are you going to do to us!?/%", "obj_dw_fcastle_green_checkpoint_slash_Step_0_gml_119_0");
	c_msgsprite(ra, 7789, 0, 0);
	c_talk_wait();
	c_sprite_set(ra, 536, 0, 0);
	c_wait(8);
	c_customfunc(function() {
		with (green) {
			sprite_index = spr_green_shakinghead;
			image_index = 0;
			scr_animate(0, 6, 0.25);
		}
	});
	c_wait(24);
	c_customfunc(function() {
		with (green) {
			delay_function(function() {
				var loc = findspriteinfo(spr_enemy_green_walk_right, "CUT", #FF6565, undefined);
				scr_lerpvar("y", y, loc.y, 17, 1, "out");
			}, 21);
		}

		dropTable();
	});
	c_wait(60);
	c_speaker("susie");
	c_msgsetloc(0, "\\E3* ..^1. you^1, uh^1, raised your prices by $1?/", "obj_dw_fcastle_green_checkpoint_slash_Step_0_gml_148_0");
	c_facenext("ralsei", "Q");
	c_msgnextloc("\\EQ* I see^1, it's the ultimate shop.../%", "obj_dw_fcastle_green_checkpoint_slash_Step_0_gml_150_0");
	c_talk_wait();
	c_customfunc(function() {
		with (green) {
			sprite_index = spr_green_nods;

			var wl = function() {
				snd_play(snd_xylophone_blink, undefined, 1.375);
				image_index = 1;
			};

			var wr = function() {
				snd_play(snd_xylophone_blink, undefined, 1);
				image_index = 0;
			};

			wl();
			delay_function(wr, 8);
			delay_function(wl, 16);
			delay_function(wr, 24);
		}
	});
	c_wait(32);
	c_customfunc(function() {
		tempface = scr_marker_fancy(0, 0, 269);

		with (tempface) {
			image_index = 21;
			image_speed = 0;
			mem = {
				x: x,
				y: y
			};
			con = 0;
			dodraw = false;

			step_func = function() {
				if (con == 0) {
					if (instance_exists(obj_face)) {
						con = 1;
						dodraw = 1;
						x = obj_face.x;
						y = obj_face.y;

						with (obj_face)
							x = -room_width;
					}
				}

				if (con == 1 && !instance_exists(obj_face)) {
					dodraw = false;
					instance_destroy();
				}
			};

			draw_func = function() {
				if (dodraw) {
					draw_sprite_ext(spr_face_susie_alt, 2, x - 27, y - 4, 2, 2, 0, c_white, 1);
					draw_sprite_ext(spr_face_r_nohat, 2, (x + 200 + 201 + 15) - 2, y - 8 - 4, 2, 2, 0, c_white, 1);
				}
			};
		}

		global.typer = 79;
		global.fc = 1;
		msgsetloc(0, "\\EC* (Thanks^1, Green...)/%", "obj_dw_fcastle_green_checkpoint_slash_Step_0_gml_218_0");
		global.facing = 0;
	});
	c_talk();
	c_wait_talk();
	var su3 = su2;
	var ra3 = ra2;
	su3.y = kr2.y - 16;
	ra3.y = kr2.y - 12;
	var rawaitlast = scr_returnwait_instance(ra2, ra3, 4);
	var suwaitlast = scr_returnwait_instance(su2, su3, 4);
	c_sel(ra);
	c_walkto(ra3, rawaitlast, "r");
	c_sel(su);
	c_walkto(su3, suwaitlast, "r");
	c_wait(max(rawaitlast, suwaitlast));
	c_sel(kr);
	c_facing("d");
	c_wait(5);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
	con = 2;
}

if (con == 2 && !instance_exists(obj_cutscene_master)) {
	global.plot = 473;
	makesave(1);

	with (menu.dinermenu)
		shine.x = shine.xstart;

	with (greennpc) {
		setxy(xstart, ystart);

		with (marker)
			setxy(xstart, ystart);
	}

	with (green)
		instance_destroy();

	global.interact = 0;
	con = 3;
}

with (table)
	reflect_jump_y = ((y - ystart) * -1) - 28;

with (greennpc) {
	if (myinteract == 3 && canwave) {
		canwave = false;
		myinteract = 4;

		var endseq = function() {
			with (marker) {
				sprite_index = spr_enemy_green_walk_right;
				image_index = 0;
				image_speed = 0;
			}

			canwave = true;
			myinteract = 0;
		};

		with (marker) {
			sprite_index = spr_enemy_green_wave_right;

			var wl = function() {
				snd_play(snd_xylophone_blink, undefined, 1.375);
				image_index = 1;
			};

			var wr = function() {
				snd_play(snd_xylophone_blink, undefined, 1);
				image_index = 0;
			};

			wl();
			delay_function(wr, 8);
			delay_function(wl, 16);
			delay_function(wr, 24);

			with (other)
				delay_function(endseq, 32);
		}
	}
}

if (global.pause_plat)
	exit;
