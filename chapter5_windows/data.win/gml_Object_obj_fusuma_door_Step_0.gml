var lv = lerper;
lerper = scr_approach(lerper, 1, 0.25);

if (state == 0) {
	var lerpval = 1;
	var dx = 0.05;

	if (lerper < 1) {
		lerpval = ease_in_sine(lerper, 0, 1, 1);
		dx = lerp(last_doorx, 0.05, lerpval);
	}

	door_x = dx;

	if (depth_yoffset == 0) {
		blocks[2].x = blocks[2].xstart;
		blocks[3].x = blocks[3].xstart;
	}

	if (lv < 1 && lerper == 1)
		depth = defaultdepth;
} else {
	var lerpval = 1;
	var dx = 0.5;

	if (lerper < 1) {
		lerpval = ease_out_sine(clamp01(lerper), 0, 1, 1);
		dx = lerp(last_doorx, 0.5, lerpval);
	}

	door_x = dx;

	if (depth_yoffset == 0 && lerper > 0) {
		blocks[2].x = -1000;
		blocks[3].x = -1000;

		if (lv == 0) {
			depth = defaultdepth - 10;

			with (mask)
				dirty = other.id;
		}
	}
}

if (!init) {
	init = true;

	if (point_distance(mean(bbox_left, bbox_right), bbox_bottom - 40, obj_mainchara.x, obj_mainchara.y) < 60) {
		state = 1;
		lerper = 1;
		depth -= 10;
		blocks[2].x = -1000;
		blocks[3].x = -1000;
		door_x = 0.5;
	}
}

if (is_elevator) {
	var elevatorfloor = instance_find(obj_fusuma_elevator, 0);

	with (obj_floorswitch) {
		if (extflag == other.elevator_flag && pressed) {
			with (elevatorfloor) {
				if (target_flag != other.extflag)
					move_to_marker(other.extflag);
			}
		}
	}

	elevatorlerp = elevatorfloor.floorlerp;

	if (state == 0 && elevatorfloor.reached_target && elevatorfloor.target_flag == elevator_flag) {
		can_open = true;
		event_user(0);
		can_open = false;

		with (obj_floorswitch) {
			if (extflag == other.elevator_flag && pressed)
				pressed = 0;
		}
	}
}

var yscale = scr_platswap_yscale();

if (yscale[0] < 0.3) {
	if (depth_adjusted) {
		depth_adjusted = false;
		scr_depth(self, depth_yoffset);
		defaultdepth = depth;

		if (state == 1)
			depth -= 10;
	}
} else if (!depth_adjusted) {
	if (floor_relative) {
		scr_plat_depthcast();
		depth -= 500000;
	} else {
		scr_plat_wallcast();
		depth -= 500000;
	}

	depth_adjusted = true;

	if (i_ex(__floortex)) {
		if (__floortex.render_in_front)
			depth -= 1000200;
		else if (floor_relative)
			scr_calculate_floortex_foreground_depth(__floortex, 0);

		defaultdepth = depth;

		if (state == 1)
			depth -= 10;
	} else {
		defaultdepth = depth;
	}
}

if (!mask_init) {
	if (instance_exists(obj_platswap)) {
		var found = false;

		with (obj_plat_fusuma_mask) {
			if (!far_background)
				found = true;
		}

		if (!found) {
			var _mask = instance_create(x, y, obj_plat_fusuma_mask);
			mask = _mask;
			_mask.depth = depth - 1;
		}
	} else if (!instance_exists(obj_fusuma_mask)) {
		var _mask = instance_create(x, y, obj_fusuma_mask);
		mask = _mask;
		_mask.depth = depth - 1;
	}

	mask_init = true;
}

with (darkzone) {
	y = other.y;
	depth = other.depth + 10000;
}

image_blend = merge_color(start_blend, c_black, yscale[0] * 0.5);

if (myinteract == 3) {
	if (instance_exists(obj_dialoguer) == false) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}
