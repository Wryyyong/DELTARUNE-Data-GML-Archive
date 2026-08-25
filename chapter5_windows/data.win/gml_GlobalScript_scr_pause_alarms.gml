function scr_pause_alarms(arg0 = 11) {
	for (i = 0; i <= arg0; i++) {
		if (alarm[i] != -1 && alarm[i] != 0)
			alarm[i]++;
	}
}
