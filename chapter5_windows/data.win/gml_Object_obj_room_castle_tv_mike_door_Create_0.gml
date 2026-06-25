con = -1;
customcon = 0;

if (scr_flag_get(1771) <= 2) {
	var mike_door_block = instance_create(160, 240, obj_solidblockDark);

	with (mike_door_block)
		image_xscale = 3;

	var mike_door_readable = instance_create(170, 240, obj_readable_room1);

	with (mike_door_readable) {
		image_xscale = 6;
		extflag = "mike_door";
	}

	show_convo = function(arg0) {
		switch (arg0) {
			case "mike_door":
				con = 10;

				if (scr_flag_get(1771) == 1)
					con = 20;

				break;
		}
	};
}
