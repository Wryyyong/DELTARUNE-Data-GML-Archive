if (!i_ex(obj_mainchara))
	exit;

if (loc_check == 0) {
	loc_check = 1;

	if (starwalker_sideswap) {
		if (obj_mainchara.x >= (room_width / 2))
			x = room_width - xstart;
	}
}

if (myinteract == 3) {
	myinteract = 0;

	with (obj_mainchara)
		onebuffer = 5;
}

if (bellcon == 1) {
	var completetime = 30;

	if (instance_exists(obj_dw_garden_susiechase))
		completetime = 12;

	belltimer += 1;

	if (belltimer == 1)
		scr_animate_time(completetime);

	if (belltimer >= completetime) {
		belltimer = 0;
		image_speed = 0;
		bellcon = 0;
		image_index = 0;
	}
}
