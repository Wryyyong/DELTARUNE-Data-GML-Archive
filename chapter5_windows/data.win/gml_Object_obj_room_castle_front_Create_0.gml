if (global.plot >= 390) {
	var credits_event = instance_create(0, 0, obj_credits_ch5_castle_front);
} else {
	var recruit_checks = ["poppup", "winglade", "mauswheel"];
	var all_recruited = true;

	for (var i = 0; i < array_length(recruit_checks); i++) {
		if (scr_enemyrecruitcheck(recruit_checks[i]))
			continue;

		all_recruited = false;
		break;
	}

	if (all_recruited && (scr_enemyrecruitcheck("sha") || scr_enemyrecruitcheck("pip")))
		var race = instance_create(0, 0, obj_room_castle_front_race);
}
