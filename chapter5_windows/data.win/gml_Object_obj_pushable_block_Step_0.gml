scr_depth();

if (movecourse == 1) {
	if (movedir == 1)
		x += 8;

	if (movedir == 0)
		y += 8;

	if (movedir == 2)
		y -= 8;

	if (movedir == 3)
		x -= 8;

	movetimer += 1;

	if (movetimer >= 5) {
		movetimer = 0;
		global.interact = 0;
		movecourse = 0;

		if (flag > 0)
			global.flag[flag] = (x * 10000) + y;
	}
}

var mult = array_get(scr_platswap_yscale(), 0);
image_index = round(mult);

if (instance_exists(solidblock)) {
	with (solidblock) {
		if (!place_meeting(other.x, other.y, obj_mainchara)) {
			x = other.x;
			y = other.y;
		}
	}
}

if (myinteract == 3) {
	if (i_ex(mydialoguer) == false) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}
