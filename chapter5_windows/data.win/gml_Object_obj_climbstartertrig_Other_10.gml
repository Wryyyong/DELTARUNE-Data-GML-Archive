if (obj_mainchara.holding_item != -4) {
	if (myinteract == 1) {
		global.interact = 1;
		myinteract = 400;
	}

	exit;
}

if (global.interact == 0 && !i_ex(obj_climb_kris) && obj_mainchara.visible == true) {
	if (myinteract == 1) {
		if (global.flag[23] == 1) {
			global.interact = 1;
			myinteract = 3;
		} else {
			global.interact = 1;
			myinteract = 400;
		}
	}
}
