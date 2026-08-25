con = -1;
customcon = 0;
times_talked = 0;
var dunk_sign = scr_marker(455, 42, spr_town_dunk_tank_banner);

with (dunk_sign) {
	image_index = (scr_flag_get(1324) == 2) ? 1 : 0;
	scr_depth();
}

var dunk_collider = instance_create(dunk_sign.x + 4, dunk_sign.y + 10, obj_solidblockLight);

with (dunk_collider) {
	image_xscale = 3.5;
	image_yscale = 4;
}

_dunk_tank = scr_marker(526, 44, spr_town_dunk_tank);

with (_dunk_tank) {
	if (scr_flag_get(1324) == 2)
		sprite_index = spr_town_dunk_tank_shadow;

	scr_depth();
}

var tank_collider = instance_create(_dunk_tank.x + 10, _dunk_tank.y + 46, obj_solidblockLight);

with (tank_collider) {
	image_xscale = 4.5;
	image_yscale = 2;
}

var dunk_tank_readable = instance_create(_dunk_tank.x + 20, _dunk_tank.y + 40, obj_readable_room1);

with (dunk_tank_readable) {
	extflag = "dunk_tank";
	image_xscale = 2.5;
	image_yscale = 2;
}

if (scr_flag_get(1324) == 1) {
	_mascot_npc = scr_marker(_dunk_tank.x + 15, _dunk_tank.y - 4, spr_npc_icemascot_fake);

	with (_mascot_npc)
		image_speed = 0.2;

	_mascot_npc.depth = _dunk_tank.depth - 10;

	if (scr_flag_get(1348) > 0) {
		with (_mascot_npc)
			instance_destroy();

		_dunk_tank.image_index = 4;
		var dunk_eyes = instance_create(_dunk_tank.x, _dunk_tank.y, obj_town_south_dunk_eyes);
		dunk_eyes.depth = _dunk_tank.depth - 5;
	}

	var banner_readable = instance_create(dunk_sign.x + 14, dunk_sign.y + 40, obj_readable_room1);

	with (banner_readable) {
		extflag = "dunk_tank_banner";
		image_xscale = 2.5;
		image_yscale = 2;
	}
} else if (scr_sideb_active()) {
	_dunk_tank.sprite_index = spr_town_dunk_tank_shadow_w;
	var banner_readable = instance_create(dunk_sign.x + 14, dunk_sign.y + 40, obj_readable_room1);

	with (banner_readable) {
		extflag = "dunk_tank_banner_w";
		image_xscale = 2.5;
		image_yscale = 2;
	}
}

show_convo = function(arg0, arg1) {
	times_talked = arg1;

	switch (arg0) {
		case "dunk_tank":
			con = 10;

			if (scr_flag_get(1348) > 0)
				con = 20;

			if (scr_sideb_active()) {
				con = 40;

				if (times_talked > 0)
					con = 45;
			}

			break;

		case "dunk_tank_banner":
			con = 25;
			break;

		case "dunk_tank_banner_w":
			con = 30;

			if (times_talked > 0)
				con = 35;

			break;
	}
};
