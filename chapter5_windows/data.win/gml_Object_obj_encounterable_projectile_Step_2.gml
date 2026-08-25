if (!encountered && place_meeting(x, y, obj_mainchara)) {
	if (global.interact == 0 || global.interact == 4) {
		if (target.encounterflag > 0)
			global.flag[54] = target.encounterflag;

		event_user(0);
	}
}
