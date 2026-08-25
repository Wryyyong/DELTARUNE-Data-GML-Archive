function scr_have_jackenstein() {
	var have_jack = scr_get_total_recruits(4) > 0 && scr_flag_get(1580) == 0;

	if (!have_jack && scr_flag_get(1580) == 1) {
		var recruit_list = scr_get_chapter_recruit_data(4);
		var any_lost = false;

		for (var i = 0; i < array_length(recruit_list); i++) {
			var recruit_id = global.flag[600 + recruit_list[i]];

			if (recruit_id == -1) {
				any_lost = true;
				break;
			}
		}

		have_jack = !any_lost;
	}

	return have_jack;
}
