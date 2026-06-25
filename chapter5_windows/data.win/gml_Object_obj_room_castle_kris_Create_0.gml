con = -1;
customcon = -1;
_dirt_marker = scr_dark_marker(214, 127, bg_dw_kris_room_dirt);

with (_dirt_marker)
	scr_depth();

_hair_marker = scr_dark_marker(422, 200, bg_dw_kris_room_hair);

with (_hair_marker)
	scr_depth();

_lamp_marker = scr_dark_marker(328, 107, bg_dw_kris_room_lamp);

with (_lamp_marker) {
	image_index = (scr_flag_get(1723) == 0) ? 0 : 1;
	scr_depth();
}

var wardrobe_readable = instance_create(151, 160, obj_readable_room1);

with (wardrobe_readable) {
	image_xscale = 2.35;
	image_yscale = 1.95;
	extflag = "krisroom_wardrobe";
}

var bookshelf_readable = instance_create(217, 159, obj_readable_room1);

with (bookshelf_readable) {
	image_xscale = 3;
	image_yscale = 1.95;
	extflag = "krisroom_bookshelf";
}

var drawer_readable = instance_create(318, 161, obj_readable_room1);

with (drawer_readable) {
	image_xscale = 3;
	image_yscale = 2.15;
	extflag = "krisroom_drawer";
}

var bed_readable = instance_create(410, 169, obj_readable_room1);

with (bed_readable) {
	image_xscale = 4.2;
	image_yscale = 4;
	extflag = "krisroom_bed";
}

var moss_flags = [106, 922, 1078, 1592];
var moss_title_active = true;

for (var i = 0; i < array_length(moss_flags); i++) {
	if (scr_flag_get(moss_flags[i]) == 1)
		continue;

	moss_title_active = false;
	break;
}

if (moss_title_active) {
	_trophy_npc = instance_create(435, 350, obj_npc_room);

	with (_trophy_npc) {
		extflag = "krisroom_trophy";
		sprite_index = bg_dw_kris_room_trophy;
		scr_depth();
	}
}

if (global.flag[394] == 1 && scr_flag_get(1458) == 0 && scr_flag_get(1459) == 0) {
	icee_cushion = instance_create(128, 224, obj_npc_sign);
	icee_cushion.sprite_index = spr_dw_icee_cushion;
	icee_cushion.setdepth = 0;
	icee_cushion.depth = 97000;

	if (scr_flag_get(710) == 2) {
		with (icee_cushion)
			instance_destroy();
	}
}

show_convo = function(arg0, arg1) {
	switch (arg0) {
		case "krisroom_wardrobe":
			con = 10;
			break;

		case "krisroom_bookshelf":
			con = 20;

			if (arg1 >= 1)
				con = 25;

			break;

		case "krisroom_drawer":
			con = 30;

			if (scr_flag_get(1723) > 0)
				con = 35;

			break;

		case "krisroom_bed":
			con = 40;

			if (arg1 >= 1)
				con = 45;

			break;

		case "krisroom_trophy":
			con = 50;
			break;
	}
};
