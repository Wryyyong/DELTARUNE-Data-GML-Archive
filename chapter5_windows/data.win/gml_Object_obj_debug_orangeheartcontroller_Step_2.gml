if (hitstop <= 0) {
	fakecamxspeed = fakecamxspeedbase + fakecamxspeedadditional;
	fakecamx += fakecamxspeed;
	var tocheck = [];
	array_push(tocheck, 478, 972, 1176, 217);
	array_push(tocheck, 1240, 1571, 364, 1015);
	array_push(tocheck, 601, 265, 711);
	var par = id;

	for (var i = 0; i < array_length(tocheck); i++) {
		with (tocheck[i]) {
			if (variable_instance_exists(id, "orangeheartControlled") && orangeheartControlled == true) {
				x += par.fakecamxspeed;

				if (object_index == obj_afterimage) {
					image_xscale *= 0.95;
					image_yscale *= 0.95;
				}
			}

			if (object_index == obj_orangeheart_word_manager)
				align_words();
		}
	}
} else {
	hitstop--;
}
