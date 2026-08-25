con = -1;
customcon = 0;
times_talked = 0;
var door_left_readable = instance_create(1518, 90, obj_readable_room1);

with (door_left_readable) {
	extflag = scr_sideb_active() ? "door_left_w" : "door_left";
	image_xscale = 1.1;
}

var door_right_readable = instance_create(1658, 90, obj_readable_room1);

with (door_right_readable) {
	extflag = scr_sideb_active() ? "door_right_w" : "door_right";
	image_xscale = 1.2;
}

if (scr_sideb_active()) {
	var pap_door_readable = instance_create(1274, 85, obj_readable_room1);

	with (pap_door_readable) {
		extflag = "door_pap_w";
		image_xscale = 1.368421;
	}

	var door_pizza_readable = instance_create(310, 92, obj_readable_room1);

	with (door_pizza_readable) {
		extflag = "door_pizza_w";
		image_xscale = 2.25;
	}
}

show_convo = function(arg0, arg1 = 0) {
	times_talked = arg1;

	switch (arg0) {
		case "door_left":
			con = 10;
			break;

		case "door_right":
			con = 20;

			if (scr_flag_get(1748) == 1)
				con = 30;

			break;

		case "door_left_w":
			con = 40;
			break;

		case "door_right_w":
			con = 50;
			break;

		case "door_pizza_w":
			con = 60;

			if (times_talked > 0)
				con = 65;

			break;

		case "door_pap_w":
			con = 70;

			if (times_talked > 0)
				con = 75;

			break;
	}
};
