if (!i_ex(obj_plat_player))
	exit;

if (global.pause_plat)
	exit;

if (softlock_detected && !place_meeting(x, y, obj_plat_player) && !scr_trigcheck_ext("antisoftlock_stay_active", 910)) {
	on_exit_softlock_zone();
	softlock_detected = false;
	exit;
}

if (!obj_plat_player.grounded)
	exit;

if (obj_plat_player.groundedprev)
	exit;

if (softlock_detected)
	exit;

if (!place_meeting(x, y, obj_plat_player))
	exit;

var elevation_array = [];
var debug = false;

if (debug)
	markerdelay = 0;

var memlist = ds_list_create();
var ground = obj_plat_player.bbox_bottom;
var groundorig = ground;
var dm = debugmarker;
var rpush = 22;
var px = (floor(obj_plat_player.x / 40) * 40) + rpush;
var py = obj_plat_player.y;
var py_minus_ground = (groundorig - py) + 2;
var major_iter = 0;

with (obj_plat_player) {
	var _upper_block_list = ds_list_create();

	while (px > other.bbox_left && major_iter < 5) {
		var pxx = px;
		px -= 40;
		var stepped_up = false;

		if (debug)
			dm(px, py);

		var iter = 0;
		var _wall = instance_place(px, py, obj_plat_block);

		while (_wall != -4 && iter < 5 && major_iter < 5) {
			var elevation;

			with (_wall) {
				iter++;

				if (_wall.extflag == "shadowplatform_malleable")
					break;

				px = (floor(bbox_right / 40) * 40) + rpush;
				stepped_up = true;
				py = bbox_top - py_minus_ground;

				if (debug)
					dm(px, py);

				ground = bbox_top;
				elevation = bbox_top;
				var upper_block = -4;

				with (obj_plat_player) {
					ds_list_clear(_upper_block_list);
					var _num_upper = instance_place_list(px, py, 1424, _upper_block_list, false);

					for (var i = 0; i < _num_upper; i++) {
						var _bl = ds_list_find_value(_upper_block_list, i);

						if (upper_block == -4 || _bl.bbox_right > upper_block.bbox_right) {
							if (_bl.image_xscale < 20 && _bl.id != other.id && _bl.extflag != "shadowplatform_malleable")
								upper_block = _bl;
						}
					}
				}

				if (upper_block != -4) {
					if (upper_block.bbox_right >= bbox_right) {
						px = max(px, (floor(upper_block.bbox_right / 40) * 40) + rpush);
						pxx = px + 40;
						iter--;
						major_iter++;
					}
				} else {
					var _myx = px + 40;
					var found_ceiling = false;
					var _bl2 = -4;

					with (obj_plat_player) {
						var ys = image_yscale;
						image_yscale *= 2;
						ds_list_clear(_upper_block_list);
						var _num_upper = instance_place_list(_myx, py + 10, 1424, _upper_block_list, false);

						for (var i = 0; i < _num_upper; i++) {
							var _bl = ds_list_find_value(_upper_block_list, i);

							if (_bl.bbox_right > other.bbox_right && _bl.image_xscale < 20 && (_bl2 == -4 || _bl.bbox_right < _bl2.bbox_right)) {
								_bl2 = _bl;
								found_ceiling = true;
							}
						}

						image_yscale = ys;
					}

					if (!found_ceiling) {
						if (array_length(elevation_array) == 0) {
							array_push(elevation_array, elevation);
						} else {
							var rise = true;

							for (var i = 0; i < array_length(elevation_array); i++) {
								if (elevation >= elevation_array[i])
									rise = false;
							}

							if (rise)
								array_push(elevation_array, elevation);
						}
					} else {
						px = max(px, (floor(_bl2.bbox_right / 40) * 40) + rpush);
						pxx = px + 40;
						iter--;
						major_iter++;

						if (debug) {
							_bl2.visible = true;
							_bl2.image_blend = c_green;
							dm(_myx, py + 10, 1);
							dm(px, py, 1);
							scr_debug_print("ceiling detected left");
						}
					}

					if (debug) {
						with (instance_create(px, py, obj_animation))
							sprite_index = spr_realisticexplosion;
					}
				}
			}

			_wall = instance_place(px, py, obj_plat_block);

			if (_wall == -4) {
				if (array_length(elevation_array) == 0) {
					array_push(elevation_array, elevation);
				} else {
					var rise = true;

					for (var i = 0; i < array_length(elevation_array); i++) {
						if (elevation >= elevation_array[i])
							rise = false;
					}

					if (rise)
						array_push(elevation_array, elevation);
				}
			}
		}

		px = pxx - 40;

		if (!stepped_up) {
			while (!place_meeting(px, py + 40, obj_plat_block) && py < (bbox_bottom + 80))
				py += 40;
		}
	}

	ds_list_destroy(_upper_block_list);
}

var stuck_left = false;
var hh = groundorig;

for (var i = 0; i < array_length(elevation_array); i++) {
	if ((elevation_array[i] - hh) < -140) {
		stuck_left = true;
		break;
	} else {
		hh = min(elevation_array[i], hh);
	}
}

debug_print_persistent("sl", "LEFT: " + string(stuck_left));

if (!stuck_left)
	exit;

var right_only_elevation = [];
rpush = 22;
px = (floor(obj_plat_player.x / 40) * 40) + rpush;
py = obj_plat_player.y;
py_minus_ground = (groundorig - py) + 2;
ground = groundorig;
major_iter = 0;

with (obj_plat_player) {
	var _upper_block_list = ds_list_create();

	while (px < other.bbox_right && major_iter < 5) {
		var pxx = px;
		px += 40;
		var stepped_up = false;

		if (debug)
			dm(px, py);

		var iter = 0;
		var _wall = instance_place(px, py, obj_plat_block);

		while (_wall != -4 && iter < 5 && major_iter < 5) {
			var elevation;

			with (_wall) {
				iter++;

				if (_wall.extflag == "shadowplatform_malleable")
					break;

				px = (floor(bbox_left / 40) * 40) + rpush;
				stepped_up = true;
				py = bbox_top - py_minus_ground;

				if (debug)
					dm(px, py);

				ground = bbox_top;
				elevation = bbox_top;
				var upper_block = -4;

				with (obj_plat_player) {
					ds_list_clear(_upper_block_list);
					var _num_upper = instance_place_list(px, py, 1424, _upper_block_list, false);

					for (var i = 0; i < _num_upper; i++) {
						var _bl = ds_list_find_value(_upper_block_list, i);

						if (upper_block == -4 || _bl.x < upper_block.x) {
							if (_bl.image_xscale < 20 && _bl.id != other.id && _bl.extflag != "shadowplatform_malleable")
								upper_block = _bl;
						}
					}
				}

				if (upper_block != -4) {
					if (upper_block.x <= x) {
						px = min(px, (floor(upper_block.x / 40) * 40) + rpush);
						pxx = px - 40;
						iter--;
						major_iter++;
					}
				} else {
					var _myx = px - 40;
					var found_ceiling = false;
					var _bl2 = -4;

					with (obj_plat_player) {
						var ys = image_yscale;
						image_yscale *= 2;
						ds_list_clear(_upper_block_list);
						var _num_upper = instance_place_list(_myx, py + 10, 1424, _upper_block_list, false);

						for (var i = 0; i < _num_upper; i++) {
							var _bl = ds_list_find_value(_upper_block_list, i);

							if (_bl.x < other.x && _bl.image_xscale < 20 && (_bl2 == -4 || _bl.x < _bl2.x)) {
								_bl2 = _bl;
								found_ceiling = true;
							}
						}

						image_yscale = ys;
					}

					if (!found_ceiling) {
						if (array_length(elevation_array) == 0) {
							array_push(elevation_array, elevation);
						} else {
							var rise = true;

							for (var i = 0; i < array_length(elevation_array); i++) {
								if (elevation >= elevation_array[i])
									rise = false;
							}

							if (rise)
								array_push(elevation_array, elevation);
						}

						if (array_length(right_only_elevation) == 0) {
							array_push(right_only_elevation, elevation);
						} else {
							var rise = true;

							for (var i = 0; i < array_length(right_only_elevation); i++) {
								if (elevation >= right_only_elevation[i])
									rise = false;
							}

							if (rise)
								array_push(right_only_elevation, elevation);
						}
					} else {
						px = min(px, (floor(_bl2.x / 40) * 40) + rpush);
						pxx = px - 40;
						iter--;
						major_iter++;

						if (debug) {
							_bl2.visible = true;
							_bl2.image_blend = c_green;
							dm(_myx, py + 10, 1);
							dm(px, py, 1);
							scr_debug_print("ceiling detected right");
						}
					}

					if (debug) {
						with (instance_create(px, py, obj_animation))
							sprite_index = spr_realisticexplosion;
					}
				}
			}

			_wall = instance_place(px, py, obj_plat_block);

			if (_wall == -4) {
				if (array_length(elevation_array) == 0) {
					array_push(elevation_array, elevation);
				} else {
					var rise = true;

					for (var i = 0; i < array_length(elevation_array); i++) {
						if (elevation >= elevation_array[i])
							rise = false;
					}

					if (rise)
						array_push(elevation_array, elevation);
				}

				if (array_length(right_only_elevation) == 0) {
					array_push(right_only_elevation, elevation);
				} else {
					var rise = true;

					for (var i = 0; i < array_length(right_only_elevation); i++) {
						if (elevation >= right_only_elevation[i])
							rise = false;
					}

					if (rise)
						array_push(right_only_elevation, elevation);
				}
			}
		}

		px = pxx + 40;

		if (!stepped_up) {
			while (!place_meeting(px, py + 40, obj_plat_block) && py < (bbox_bottom + 80))
				py += 40;
		}
	}

	ds_list_destroy(_upper_block_list);
}

var stuck_right = false;
hh = groundorig;

for (var i = 0; i < array_length(right_only_elevation); i++) {
	if ((right_only_elevation[i] - hh) < -140) {
		stuck_right = true;
		break;
	} else {
		hh = min(right_only_elevation[i], hh);
	}
}

if (stuck_right) {
	stuck_right = false;
	hh = groundorig;

	for (var i = 0; i < array_length(elevation_array); i++) {
		scr_debug_print(string(elevation_array[i] - hh));

		if ((elevation_array[i] - hh) < -140) {
			stuck_right = true;
			break;
		} else {
			hh = min(elevation_array[i], hh);
		}
	}
}

debug_print_persistent("sr", "RIGHT: " + string(stuck_right));

if (!stuck_right)
	exit;

if (conversation > 0 && conversation_progress >= 0) {
	if (conversation_progress == 0) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EJ* We're stuck..^1. here^1, Kris^1, try again!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_antisoftlock_zone_slash_Step_0_gml_199_0");
		d_make_plat(0, 1);
	} else if (conversation_progress == 1) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\E2* That's okay^1, Kris^1, try again!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_antisoftlock_zone_slash_Step_0_gml_204_0");
		d_make_plat(0, 1);
	} else if (conversation_progress == 2) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\E5* You don't have to do it on purpose.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_antisoftlock_zone_slash_Step_0_gml_209_0");
		d_make_plat(0, 1);
	} else if (conversation_progress == 3) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\E7* Maybe it's kinda fun though.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_plat_antisoftlock_zone_slash_Step_0_gml_214_0");
		d_make_plat(0, 1);
	}

	conversation_progress++;

	if (conversation_progress == 4) {
		conversation_progress = -1;
		scr_flag_set_ext(CONVERSATION_FLAG, CONVERSATION_END_FLAGBIT, 1);
	} else {
		scr_flag_set_ext(CONVERSATION_FLAG, CONVERSATION_FLAGBIT, conversation_progress, 2);
	}
}

softlock_detected = true;
scr_debug_print("stuck");
on_softlock_detected();
