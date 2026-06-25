myinteract = 0;
talked = 0;
checked = 0;
image_xscale = 2;
image_yscale = 2;
con = -1;
image_speed = 0;
teleportmode = 0;
door_destination = room;
door_location = room;
on = 1;
_door_list = [];
_chosen_area = -4;
weirdlight = scr_dark_marker(x + 6, y + 96, spr_weirdlight);

with (weirdlight) {
	depth = 895000;
	image_speed = 0.125;
}

if (global.chapter == 5) {
	scr_depth();

	if (global.plot < 440)
		on = 0;
}

if (on == 0) {
	con = 10;
	sprite_index = spr_shortcut_door_off;

	with (weirdlight)
		instance_destroy();
} else {
	con = 0;
}
