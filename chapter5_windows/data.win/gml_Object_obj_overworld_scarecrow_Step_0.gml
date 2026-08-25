if (animtype == 1) {
	var fakespeed = 1/3;
	image_index += fakespeed;

	if (floor(image_index) == 0 || floor(image_index) == 3)
		image_index += fakespeed;
}

if (con == 1) {
	timer++;

	if (timer == 25) {
		global.flag[54] = encounterflag;
		scr_battle(encounterno, false, emarker);
		instance_destroy();
		animtype = 0;
	}
}

if (!instance_exists(obj_climb_kris))
	scr_depth();
else
	depth = 21000;
