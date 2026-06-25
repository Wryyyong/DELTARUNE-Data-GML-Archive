buffer = 0;
saved = 0;
selnoise = 0;
movenoise = 0;
depth = 10;
threebuffer = 0;
hasitems = false;
_weird_mode = scr_sideb_active();

if (global.chapter >= 2) {
	if (scr_havechar("su"))
		global.cinstance[0] = instance_create(obj_mainchara.x - 3, obj_mainchara.y - 6, obj_caterpillarchara);

	if (scr_havechar("no")) {
		global.cinstance[1] = instance_create(obj_mainchara.x - 6, obj_mainchara.y - 9, obj_caterpillarchara);
		global.cinstance[1].name = "noelle";
		global.cinstance[1].target = 24;
	}
}

_toast_timer = false;

if (room != room_torhouse) {
	if (scr_flag_get(1745) >= 300)
		exit;

	if (scr_flag_get(1437) == 1 && scr_flag_get(1745) < 300)
		_toast_timer = true;
}
