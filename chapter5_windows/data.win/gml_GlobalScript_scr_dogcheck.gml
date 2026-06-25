function scr_dogcheck() {
	if (scr_debug())
		return 0;

	var rooms = scr_get_room_list();
	var dog_check = true;

	for (var i = 0; i < array_length(rooms); i++) {
		if (rooms[i].room_id == global.currentroom) {
			dog_check = false;
			break;
		}
	}

	return dog_check;
}
