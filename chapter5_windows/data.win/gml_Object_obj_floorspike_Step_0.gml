if (!init) {
	init = true;

	if (extflag != "") {
		with (obj_floorswitch) {
			if (extflag == other.extflag) {
				other.swtch = self;
				break;
			}
		}
	}
}

if (image_index == 0 && swtch != -4 && instance_exists(collision) && swtch.pressed) {
	collision.x = -999;
	image_index = 1;
}

if (image_index == 1 && swtch != -4 && instance_exists(collision) && !swtch.pressed) {
	if (!place_meeting(x, y, obj_mainchara) && !place_meeting(x, y, obj_caterpillarchara)) {
		collision.x = x;
		image_index = 0;
	}
}

if (image_index == 0)
	event_user(0);

if (i_ex(obj_dw_garden_secretfox) && instance_exists(collision))
	collision.x = x;
