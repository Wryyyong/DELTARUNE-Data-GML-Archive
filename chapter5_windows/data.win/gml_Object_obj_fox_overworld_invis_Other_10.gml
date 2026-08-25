if (stalled)
	exit;

if (encountered == 0) {
	var stamp = instance_create_depth(x + (0.5 * sprite_width), (y + sprite_height) - 20, depth, obj_foxstamp);

	if (vertical)
		stamp.paw_frame = 4 - (2 * sign(vspeed));
	else
		stamp.paw_frame = 2 - (2 * sign(hspeed));
}

if (send_back_to_marker != "") {
	with (instance_create(x - 50, y - 80, obj_animation)) {
		sprite_index = spr_poof;
		image_xscale = 2;
		image_yscale = 2;
		image_speed = 0.5;
	}

	global.interact = 1;
	stalled = 1;
	alarm[9] = 5;
} else {
	event_inherited();
}
