if (init == 0) {
	switch (image_index) {
		case 1:
			doorRoom = room + ROOM_INITIALIZE;
			break;

		case 2:
			doorRoom = room - ROOM_INITIALIZE;
			break;

		case 3:
			doorRoom = room + room_battletest;
			break;

		case 4:
			doorRoom = room - room_battletest;
			break;

		case 5:
			doorRoom = room + room_cutscene_tester;
			break;

		case 6:
			doorRoom = room - room_cutscene_tester;
			break;

		default:
			break;
	}

	if (image_index != 0)
		doorEntrance = image_index;

	if (doorSpecial != "none") {
		if (doorSpecial == "hospital") {
			if (variable_global_exists("pre_hospital_room")) {
				doorRoom = global.pre_hospital_room;

				if (variable_global_exists("pre_hospital_entrance"))
					doorEntrance = global.pre_hospital_entrance;
			} else {
				doorRoom = room_dw_garden_floradinnencounter;
				doorEntrance = 4;
			}
		}
	}

	init = 1;
}
