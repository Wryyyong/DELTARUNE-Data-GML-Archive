if (global.chapter == 5) {
	if (global.plot >= 60 && global.plot < 80)
		var lw09_event = instance_create(0, 0, obj_ch5_LW09);
	else if (global.plot >= 390)
		var credits_event = instance_create(0, 0, obj_credits_ch5_castle_area_1);
}
