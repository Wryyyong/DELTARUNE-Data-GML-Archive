if (con == 0) {
	if (myint.myinteract == 3) {
		scr_flag_set_ext(1762, 2, 1, 2);

		with (myint)
			instance_destroy();

		global.interact = 1;
		scr_shakeobj();
		snd_play(snd_wing);
		timer = 0;
		con = 0.5;
	}
}

if (con == 0.5) {
	timer++;

	if (timer == 13) {
		con = 1;
		timer = 0;
	}
}

if (con == 1) {
	timer++;

	if (timer == 1) {
		kawkaw = scr_marker_ext(x - 4, y - 18, spr_kawkaw_emerge, 2, 2);

		with (kawkaw)
			scr_lerpvar("image_index", 0, 3, 6);

		vspeed = -13;
		gravity = 0.86;
		scr_lerpvar("x", x, x + 8, 26);
		snd_play(snd_bottlepop, undefined, 1.4);
	}

	if (timer == 27) {
		y = scr_even(y);
		vspeed = 0;
		gravity = 0;
		snd_play(snd_bottlepop, 0.8, 2.2);
		con = 2;
		timer = 0;
	}
}

if (con == 2) {
	timer++;

	if (timer == 15) {
		snd_play(snd_tensionhorn);
		snd_play_delay(snd_tensionhorn, 10, undefined, 1.1);
	}

	if (timer == 30) {
		with (kawkaw) {
			sprite_index = spr_kakaw_idle;
			setxy(x - 4, y - 6);
			depth = 5000;
		}

		fakehat = scr_marker_centered_frominstance(id);

		with (fakehat) {
			depth = 5001;
			vspeed = -16;
			gravity = 1;
			hspeed = -3;
			scr_lerpvar("image_angle", 0, 720, 80);
			scr_doom(id, 80);
		}

		global.flag[54] = 1478;
		scr_battle(202, 3, -4, kawkaw);

		with (obj_scarecrow_overworld)
			instance_destroy();

		with (obj_dw_fcastle_sandtrap_shijoke) {
			if (scarecrow)
				instance_destroy();
		}

		with (obj_dw_fcastle_sandtrap)
			scarecrowcreatecon = 99;

		visible = false;
		con = 300;
	}
}

if (con == 300 && !instance_exists(obj_battleback)) {
	global.interact = 0;
	instance_destroy();
}
