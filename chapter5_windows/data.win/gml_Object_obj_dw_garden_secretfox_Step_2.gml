event_inherited();

if (con == 0) {
	if (target_object != -4) {
		var d = target_object.depth;

		if (variable_instance_exists(target_object, "marker")) {
			d = target_object.marker.depth;

			with (target_object.marker)
				scr_depth();
		}

		x = target_object.x;
		y = target_object.y;
		depth = d + 1;
	}
}

if (held) {
	if (instance_exists(obj_dw_garden_mushrooms)) {
		with (obj_mainchara)
			other.depth = depth - 1;
	} else {
		scr_depth(id, 32);
	}
}
