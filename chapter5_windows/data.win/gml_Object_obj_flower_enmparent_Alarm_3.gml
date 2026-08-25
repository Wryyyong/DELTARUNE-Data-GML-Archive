if (paused || custom_paused) {
	alarm[3] = 1;
	exit;
}

if (hp <= 0) {
	alarm[3] = 2;
	scr_whiteflash(self, 1);
}
