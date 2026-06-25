if (!init) {
	init = true;

	if (global.plot < 390) {
		if (scr_trigcheck_ext("notbunny", id)) {
			with (scr_marker_ext(x, y, spr_dw_cliff_bunnyfarm_bunnyharvest, 2, 2, undefined, undefined)) {
				depth = 100000 - ((y * 10) + 540);

				if ((instance_number(object_index) % 3) == 0) {
					x += 26;
					image_xscale = -2;
				}
			}

			instance_destroy();
			exit;
		}
	}
}

if (con == 0) {
	var cantgo = false;

	with (object_index) {
		if (held || buffer)
			cantgo = true;
	}

	if (!cantgo && myint.myinteract >= 3) {
		snd_play(snd_noise);
		snd_play_delay(snd_wing, 6, undefined, 1.2);
		con = 1;
		global.interact = 1;
		scr_animate_time(12);
		con = 1.5;
		depth = obj_mainchara.depth - 1;
	}

	if (cantgo)
		myint.myinteract = 0;
}

if (con == 1.5) {
	if (image_index >= 4) {
		var targx = obj_mainchara.x + 6;
		var targy = obj_mainchara.y - 14 - 26;
		scr_lerpvar("x", x, targx, 4, 1, "in");
		scr_lerpvar("y", y, targy, 4, 2, "out");
		con = 1.6;
		scr_delay_var("con", 2, 4);
	}
}

if (con == 2) {
	snd_play(snd_item);

	with (myint)
		instance_destroy();

	global.interact = 0;
	held = true;
	con = 3;
	timer = 0;
}

if (con == 4) {
	buffer--;

	if (y > (cameray() + 480 + 10))
		instance_destroy();
}
