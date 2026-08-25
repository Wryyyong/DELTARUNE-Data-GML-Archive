if (instance_exists(solidblock) && !place_meeting(x, y, obj_mainchara)) {
	solidblock.x = x;
	solidblock.y = y;
}

if (myinteract == 3) {
	if (i_ex(mydialoguer) == false) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}
