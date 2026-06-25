function scr_phoneadd(arg0) {
	i = 0;
	loop = 0;
	noroom = 1;
	global.phone[8] = 999;

	for (i = 0; i < 8; i++) {
		if (global.phone[i] == 0) {
			global.phone[i] = arg0;
			noroom = 0;
			break;
		}
	}

	scr_phonename();
}
