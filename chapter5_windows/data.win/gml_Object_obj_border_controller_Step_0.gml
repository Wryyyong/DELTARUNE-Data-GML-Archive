if (_custom_show) {
	if (room == room_dw_garden_floradinnencounter) {
		var border_show = false;

		with (obj_sakurafubuki_new) {
			if (transition_stage == 1)
				border_show = true;
		}

		if (border_show) {
			_custom_show = false;
			show_border(0.011111111111111112);
		}
	}
}
