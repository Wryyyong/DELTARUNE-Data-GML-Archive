if (!init) {
	init = 1;

	with (obj_smalldough) {
		visible = true;
		su_act.blocked = false;
	}
}

var inc = 1;

if (global.pause_plat) {
	act_lenient--;

	if (act_lenient > 0) {
		inc = 0;
		exit;
	} else {
		inc = 0.1;
	}
}

if (con == 0) {
	timer++;

	if (count_up) {
		if (counts_down)
			timeleft += inc;
	} else if (counts_down) {
		timeleft -= inc;
	}

	var all_broken = true;
	var any_broken = timer >= 30;
	remaining_bread = 0;

	with (obj_smalldough) {
		if (visible) {
			all_broken = false;
			other.remaining_bread++;
		} else {
			any_broken = true;
		}
	}

	if (!all_broken && any_broken > 0) {
		counts_down = true;
		timer_state = 1;
		timer_cutscene_mode = false;
	}

	if (all_broken) {
		counts_down = false;
		showfinaltime = 90;

		with (obj_dw_garden_hopschef)
			bread_sequence_end(true);

		con = 1;
	} else if (count_up) {
	} else if (timeleft <= 0) {
		with (obj_dw_garden_hopschef)
			bread_sequence_end(false);

		con = 1;
	}
}

if (con == 1) {
	won_challenge = true;

	with (obj_smalldough) {
		if (visible)
			other.won_challenge = false;
	}
}
