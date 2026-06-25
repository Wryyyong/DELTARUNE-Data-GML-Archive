var chasing = false;

if (chasing) {
	var repositioned = 0;

	if (place_meeting(x, y, obj_solidblock) || place_meeting(x, y, obj_solidenemy)) {
		if (!place_meeting(x - hsp, y, obj_solidblock) && !place_meeting(x - hsp, y, obj_solidenemy)) {
			x -= hsp;
			repositioned = 1;
		}

		if (!repositioned && !place_meeting(x, y - vsp, obj_solidblock) && !place_meeting(x, y - vsp, obj_solidenemy)) {
			y -= vsp;
			repositioned = 1;
		}

		if (!repositioned) {
			x -= hsp;
			y -= vsp;
		}
	}
}
