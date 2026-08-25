con = -1;
npc_animate = false;
npc_animate_target = -4;
times_talked = 0;
_rudinn_marker = scr_dark_marker(420, 682, spr_diamondm_idle);

with (_rudinn_marker)
	scr_depth();

_rudinn_ranger_marker = scr_dark_marker(300, 682, spr_daimond_knight_idle);

with (_rudinn_ranger_marker) {
	scr_flip("x");
	scr_depth();
	x = 313;
}

_mizzle_marker = scr_dark_marker(318, 677, spr_holywater_alarm_pink);

with (_mizzle_marker) {
	sprite_index = spr_holywater_alarm_pink;
	image_speed = 0;
	scr_depth();
}

_mizzle_readable = instance_create(_mizzle_marker.x + 30, _mizzle_marker.y + 40, obj_readable_room1);

with (_mizzle_readable) {
	extflag = "mizzle";
	image_xscale = 2.5;
	image_yscale = 2;
}

_rudinn_readable = instance_create(_rudinn_marker.x + 20, _rudinn_marker.y + 40, obj_readable_room1);

with (_rudinn_readable) {
	extflag = "mizzle_rudinn";
	image_xscale = 2;
	image_yscale = 2;
}

_ranger_readable = instance_create(_rudinn_ranger_marker.x - 70, _rudinn_ranger_marker.y + 40, obj_readable_room1);

with (_ranger_readable) {
	extflag = "mizzle";
	image_xscale = 2;
	image_yscale = 2;
}

_mizzle_block = instance_create(_mizzle_marker.x + 20, _mizzle_marker.y + 40, obj_solidblockDark);

with (_mizzle_block)
	image_xscale = 1.8;

_mizzle_siner = 0;
_mizzle_hover = true;
_rudinn_block = instance_create(_rudinn_marker.x + 10, _rudinn_marker.y + 40, obj_solidblockDark);

with (_rudinn_block)
	image_xscale = 1.5;

_rudinn_ranger_block = instance_create(_rudinn_ranger_marker.x - 60, _rudinn_ranger_marker.y + 40, obj_solidblockDark);

with (_rudinn_ranger_block)
	image_xscale = 1.5;

show_convo = function(arg0, arg1 = 0) {
	npc_animate = false;
	npc_animate_target = -4;
	times_talked = arg1;

	switch (arg0) {
		case "mizzle_rudinn":
			con = 10;
			break;

		case "mizzle":
			con = 30;

			if (scr_flag_get(1857) == 1)
				con = 80;

			break;

		case "mizzle_rudinn_ranger":
			con = 90;
			break;
	}
};

refresh = function() {
	if (scr_flag_get(1857) == 0)
		exit;

	with (_ranger_readable) {
		extflag = "mizzle_rudinn_ranger";
		read = 0;
	}

	with (_mizzle_readable)
		read = 0;

	with (_rudinn_marker)
		instance_destroy();

	with (_rudinn_readable)
		instance_destroy();

	with (_rudinn_block)
		instance_destroy();
};

refresh();
