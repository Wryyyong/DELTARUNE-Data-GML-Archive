con = -1;
customcon = 0;
npc_animate = false;
times_talked = 0;
_trigger = -4;
_cup_marker = -4;
teacup_marker = scr_marker(1725, 90, spr_festival_tearide);

with (teacup_marker) {
	image_index = (scr_flag_get(1324) == 2) ? 1 : 0;
	scr_depth();
}

teacup_collider = instance_create(teacup_marker.x, 110, obj_solidblockLight);

with (teacup_collider) {
	image_xscale = 6;
	image_yscale = 2;
}

refresh_cups = function() {
	if (scr_flag_get(1390) >= 1) {
		var teacup_sprite = (scr_flag_get(1390) == 2) ? 7239 : 7535;

		if (_cup_marker == -4) {
			_cup_marker = scr_marker(1774, 84, teacup_sprite);
			_cup_marker.depth = teacup_marker.depth - 10;
			_cup_marker.image_index = (scr_flag_get(1324) == 2) ? 1 : 0;
		} else {
			_cup_marker.sprite_index = teacup_sprite;
		}
	}
};

refresh_cups();

if (scr_sideb_active()) {
	teacup_readable = instance_create(teacup_marker.x + 10, teacup_marker.y + 30, obj_readable_room1);

	with (teacup_readable) {
		extflag = "teacup_ride_w";
		image_xscale = 5;
	}

	var stall_readable = instance_create(1870, 111, obj_readable_room1);

	with (stall_readable)
		extflag = "teacup_sans_w";
} else if (scr_flag_get(1324) == 1) {
	sans_npc = scr_marker(1872, 102, spr_sans_d);

	with (sans_npc)
		scr_depth();

	teacup_readable = instance_create(teacup_marker.x + 10, teacup_marker.y + 30, obj_readable_room1);

	with (teacup_readable) {
		extflag = "teacup_ride";
		image_xscale = 5;
	}

	var stall_readable = instance_create(1870, 111, obj_readable_room1);

	with (stall_readable)
		extflag = "teacup_sans";
}

show_convo = function(arg0, arg1 = 0) {
	times_talked = arg1;

	switch (arg0) {
		case "teacup_sans":
			if (scr_flag_get(1759) == 0) {
				var sans_event = instance_create(0, 0, obj_town_sans);

				with (sans_event)
					show_convo();
			} else if (scr_flag_get(1390) == 0) {
				con = 10;
			} else if (scr_flag_get(1390) == 1) {
				con = 20;

				if (times_talked > 0)
					con = 30;
			} else if (scr_flag_get(1390) == 2) {
				con = 35;
			}

			break;

		case "teacup_ride":
			if (scr_flag_get(1390) == 0) {
				if (scr_flag_get(1760) == 0)
					scr_flag_set(1760, 1);

				con = 40;
			} else if (scr_flag_get(1390) == 1) {
				con = 50;

				if (times_talked > 0)
					con = 60;
			} else if (scr_flag_get(1390) == 2) {
				con = 65;
			}

			break;

		case "teacup_ride_w":
			con = 70;

			if (times_talked > 0)
				con = 72;

			break;

		case "teacup_sans_w":
			con = 80;

			if (times_talked > 0)
				con = 82;

			break;
	}
};

create_trigger = function() {
	if (_trigger != -4)
		exit;

	_trigger = instance_create(1600, 100, obj_trigger);

	with (_trigger)
		image_yscale = 20;
};
