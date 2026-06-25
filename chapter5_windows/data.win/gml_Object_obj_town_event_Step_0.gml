if (room == room_town_south) {
	if (con == 50 && !d_ex()) {
		snd_play(snd_noise);
		con = 51;
		alarm[4] = 28;
	}

	if (con == 51) {
		global.interact = 1;

		with (policewindow)
			image_index += 0.1;
	}

	if (con == 52) {
		global.msg[0] = stringsetloc("* (They just closed the blinds...)/%", "obj_town_event_slash_Step_0_gml_120_0");
		instance_create(0, 0, obj_dialoguer);
		con = 53;
	}

	if (con == 53 && !d_ex()) {
		global.interact = 0;
		global.facing = 0;
		con = 55;
	}
}
