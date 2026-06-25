myinteract = 0;
talked = 0;
image_speed = 0;
itemflag = 1307;
itemtype = "armor";
itemidchest = 4;
close = 0;
extratext = 0;
extraevent = 0;

if (global.darkzone == 1) {
	image_xscale = 2;
	image_yscale = 2;
}

if (room == room_dw_castle_west_cliff) {
	itemidchest = 21;
	itemflag = 142;
	var qualify = 0;

	if (global.flag[468] > 0)
		qualify = 1;

	if (global.flag[142] == 1)
		qualify = 0;

	if (global.flag[571] == 1 || global.flag[468] == 2)
		itemtype = "weapon";
	else
		itemtype = "armor";

	if (qualify == 0) {
		instance_destroy();
		visible = 0;
	}
}

if (global.flag[itemflag] == 1)
	image_index = 1;

scr_depth();
