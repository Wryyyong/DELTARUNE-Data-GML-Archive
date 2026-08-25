event_inherited();

if (con == 0) {
	con = 1;
	var target = 1200;

	if (!i_ex(obj_mainchara))
		target = 912;

	scr_lerpvar("x", target.x + 400, target.x - 200, 65, 1, "in");
	scr_lerpvar("y", target.y - 260, target.y + 360, 65, 1, "in");
	scr_doom(self, 65);
}

if (con == 2) {
	hspeed = x - xprevious;
	vspeed = y - yprevious;
}

if (y > room_height)
	instance_destroy();

if (encounterflag <= 0)
	exit;

if (place_meeting(x, y, obj_mainchara)) {
	if (global.interact == 0 || global.interact == 4) {
		if (encounterflag > 0)
			global.flag[54] = encounterflag;

		myencounter = encounterflag;
		event_user(0);

		with (obj_falling_leaf)
			encounterflag = 0;
	}
} else if (place_meeting(x, y, obj_plat_player)) {
	if (encounterflag > 0)
		global.flag[54] = encounterflag;

	myencounter = encounterflag;
	scr_plat_encounter(self);

	with (obj_falling_leaf)
		encounterflag = 0;

	instance_destroy();
}
