if (scr_debug()) {
	if (audio_is_paused(global.currentsong[1]))
		audio_resume_sound(global.currentsong[1]);
}

con = -1;
customcon = 0;
napstablook_npc = -4;
napstablook_hover = true;
napstablook_siner = 0;
star_bell = scr_marker(252, 105, spr_town_strength_bell);

with (star_bell)
	depth = 98560;

hammer_left = scr_marker(232, 96, spr_town_strength_tester_hammer);

with (hammer_left)
	depth = 99000;

hammer_right = scr_marker(260, 96, spr_town_strength_tester_hammer);

with (hammer_right)
	depth = 99000;

var hammer_block = instance_create(hammer_left.x, hammer_left.y, obj_solidblock);

with (hammer_block)
	image_xscale = 2.5;

if (scr_flag_get(1324) == 1) {
	strength_tester_active = false;
	strength_tester_timer = 0;
	strength_tester_countdown = false;
	strength_tester_countdown_finish = false;
	countdown_chars = [8, 6, 6];
	countdown_char_index = 0;
	countdown_char_count = 0;
	countdown_char_max = countdown_chars[countdown_char_index];
	kris_hammer_raise = false;
	kris_hammer_timer = 0;
	noelle_shock = false;
	noelle_late_con = 0;
	noelle_countdown = instance_create(0, 0, obj_town_south_strength_countdown);
	noelle_countdown_start = false;
	hit_ready = false;
	napstablook_npc = scr_marker(320, 90, spr_npc_napstablook);

	with (napstablook_npc)
		scr_depth();

	napstablook_collider = instance_create(napstablook_npc.x, napstablook_npc.y + 20, obj_solidblock);
	napstablook_readable = instance_create(napstablook_npc.x, napstablook_npc.y + 20, obj_readable_room1);

	with (napstablook_readable)
		extflag = "strength_napsta";

	doggreater_npc = scr_marker(72, 126, spr_npc_prisoner_dog_big);

	with (doggreater_npc)
		scr_depth();

	doggreater_collider = instance_create(doggreater_npc.x + 2, doggreater_npc.y + 28, obj_solidblock);

	with (doggreater_collider) {
		image_xscale = 2.1;
		image_yscale = 1;
	}

	doggreater_readable = instance_create(doggreater_npc.x + 4, doggreater_npc.y + 30, obj_readable_room1);

	with (doggreater_readable) {
		extflag = "strength_doggreater";
		image_xscale = 1.5;
	}

	doggo_npc = scr_marker(133, 167, spr_npc_prisoner_dog_eye);

	with (doggo_npc)
		scr_depth();

	doggo_readable = instance_create(doggo_npc.x + 2, doggo_npc.y + 10, obj_readable_room1);

	with (doggo_readable) {
		extflag = "strength_doggo";
		image_yscale = 1.5;
	}

	dogaressa_npc = scr_marker(133, 90, spr_npc_prisoner_dog_m);

	with (dogaressa_npc)
		scr_depth();

	dogaressa_readable = instance_create(dogaressa_npc.x, dogaressa_npc.y + 10, obj_readable_room1);

	with (dogaressa_readable) {
		extflag = "strength_dogaressa";
		image_yscale = 1.4;
	}

	dogamy_npc = scr_marker(160, 90, spr_npc_prisoner_dog_f);

	with (dogamy_npc)
		scr_depth();

	dogamy_readable = instance_create(dogamy_npc.x, dogamy_npc.y + 10, obj_readable_room1);

	with (dogamy_readable) {
		extflag = "strength_dogamy";
		image_yscale = 1.4;
	}

	dog_collider = instance_create(136, 110, obj_solidblock);

	with (dog_collider)
		image_xscale = 2.4;

	doggo_collider = instance_create(doggo_npc.x + 2, doggo_npc.y + 20, obj_solidblock);
	lesser_npc = instance_create(206, 90, obj_town_south_strength_lesser);

	with (lesser_npc)
		scr_depth();

	strength_tester = instance_create(240, 110, obj_readable_room1);

	with (strength_tester)
		extflag = "strength_tester";

	hit_bell = function() {
		with (star_bell) {
			scr_lerpvar("y", ystart, y - 44, 8, 3, "out");
			scr_script_delayed(scr_lerpvar, 30, "y", y - 44, ystart, 30);
		}

		scr_script_delayed(snd_play, 8, snd_bell);

		with (doggo_npc) {
			scr_delay_var("sprite_index", 917, 8);
			scr_delay_var("sprite_index", 1382, 30);
		}

		with (doggreater_npc) {
			scr_delay_var("sprite_index", 8079, 8);
			scr_delay_var("sprite_index", 1381, 30);
		}

		with (lesser_npc)
			stretch();
	};

	form_line = function() {
		c_snd_play(snd_noise);
		c_var_instance(hammer_left, "visible", true);
		c_var_instance(hammer_right, "visible", true);
		var kr_x_pos = 266;
		var kr_y_pos = 110;
		var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 2);
		c_sel(kr);
		c_autowalk(1);
		c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
		c_delayfacing(kr_walktime + 1, "r");
		var su_x_pos = kr_x_pos - 28;
		var su_y_pos = kr_y_pos - 6;
		var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 2);
		c_sel(su);
		c_autowalk(1);
		c_walkdirect(su_x_pos, su_y_pos, su_walktime);
		c_delayfacing(su_walktime + 1, "r");
		var no_x_pos = kr_x_pos - 54;
		var no_y_pos = kr_y_pos - 9;
		var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 2);
		c_sel(no);
		c_autowalk(1);
		c_walkdirect(no_x_pos, no_y_pos, no_walktime);
		c_delayfacing(no_walktime + 1, "r");
		c_wait(30);
	};
} else if (scr_sideb_active()) {
	strength_tester = instance_create(240, 110, obj_readable_room1);

	with (strength_tester)
		extflag = "strength_tester_w";
}

show_convo = function(arg0) {
	switch (arg0) {
		case "strength_napsta":
			con = 10;
			break;

		case "strength_dogaressa":
			con = 20;

			if (scr_flag_get(1381) == 1)
				con = 22;

			break;

		case "strength_dogamy":
			con = 30;

			if (scr_flag_get(1380) == 1)
				con = 32;

			break;

		case "strength_doggo":
			con = 40;
			break;

		case "strength_tester":
			con = 50;

			if (scr_flag_get(1382) > 0 && scr_flag_get(1382) < 4)
				con = 60;

			break;

		case "strength_doggreater":
			con = 70;
			break;

		case "strength_tester_w":
			con = 80;
			break;
	}
};
