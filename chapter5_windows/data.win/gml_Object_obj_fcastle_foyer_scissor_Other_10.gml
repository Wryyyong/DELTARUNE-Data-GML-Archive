if (con != 0)
	exit;

con = 1;
timer = 0;
global.interact = 1;

if (index == 0) {
	global.flag[1454] = 100;

	with (obj_doorAny) {
		if (doorEntrance == 4)
			doorEntrance = 8;
	}
} else {
	global.flag[1455] = 100;

	with (obj_doorAny) {
		if (doorEntrance == 5)
			doorEntrance = 9;
	}
}
