new_prints = [];
queued_prints = 0;
var _outline = 10267098;
var _printColors = [];
var _printA = 9082309;
var _printB = 8555703;
var _dark = 8819136;
var _sand = id;
var _updated = false;

with (obj_mainchara) {
	if (!visible)
		continue;

	var _step = floor(image_index);

	if (_step != other.kr_step) {
		if ((_step % 2) == 1) {
			var _foot = other.kr_prints[global.facing];
			other.create_print(x + 20, y + 66, _foot, _step, global.facing);
			_updated = true;
		}

		other.kr_step = _step;
	}
}

with (obj_caterpillarchara) {
	if (!visible)
		continue;

	var _step = floor(image_index);

	if (name == "susie" && _step != other.su_step) {
		if ((_step % 2) == 1) {
			var _foot = other.su_prints[facing[target]];
			other.create_print(x + 26, y + 84, _foot, _step, facing[target]);
			_updated = true;
		}

		other.su_step = _step;
	}

	if (name == "ralsei" && _step != other.ra_step) {
		if ((_step % 2) == 1) {
			var _foot = other.ra_prints[facing[target]];
			other.create_print(x + 22, y + 78, _foot, _step, facing[target]);
			_updated = true;
		}

		other.ra_step = _step;
	}
}

with (obj_wateringcan_pedestal_huge) {
	if (holding_huge_watering_can) {
		var _step = floor(obj_mainchara.image_index);

		if (_step != other.kr_step) {
			if (!is_pouring && (_step % 2) == 1) {
				var _foot = other.kr_prints[global.facing];
				var targx = watering_can_x;
				var targy = watering_can_y;
				other.create_print((targx - 18) + 20, targy + 66, other.kr_prints[global.facing], _step, global.facing);
				other.create_print((targx - 18 - 40) + 26, (targy - 14) + 84, other.su_prints[global.facing], _step, global.facing);
				other.create_print((targx - 18) + 40 + 22, (targy - 12) + 78, other.ra_prints[global.facing], _step, global.facing);
				_updated = true;
			}

			other.kr_step = _step;
		}
	}
}

with (obj_actor) {
	if (!visible)
		continue;

	if (sprite_index == -4)
		continue;

	if (!variable_instance_exists(id, "__addedtosand")) {
		__addedtosand = true;
		array_push(other.b_step, 0);
		__mysandid = array_length(other.b_step);
	} else {
		var domake = true;
		var _step = floor(image_index);
		var _mainactor = false;

		if (__mysandid < array_length(other.b_step)) {
			if (_step != other.b_step[__mysandid] && (_step % 2) == 1) {
				var footspr = 7996;
				var loc = {
					x: x,
					y: y
				};
				var _facing;

				switch (name) {
					case "susie":
						domake = false;

						if (sprite_index == rsprite || sprite_index == dsprite || sprite_index == usprite || sprite_index == lsprite || sprite_index == spr_susie_walk_right_worried_dw || sprite_index == spr_susie_walk_down_dw_shock) {
							loc.x = x + 26;
							loc.y = y + 84;
							domake = true;
							_mainactor = true;
						}

						_facing = scr_actor_get_facing(sprite_index);

						if (sprite_index == spr_susie_walk_right_worried_dw)
							_facing = 1;

						if (sprite_index == spr_susie_walk_down_dw_shock)
							_facing = 0;

						footspr = other.su_prints[_facing];
						break;

					case "ralsei":
						domake = false;

						if (sprite_index == rsprite || sprite_index == dsprite || sprite_index == usprite || sprite_index == lsprite || sprite_index == spr_ralsei_walk_right_worried || sprite_index == spr_ralsei_walk_down_shock) {
							loc.x = x + 22;
							loc.y = y + 78;
							domake = true;
							_mainactor = true;
						}

						_facing = scr_actor_get_facing(sprite_index);

						if (sprite_index == spr_ralsei_walk_right_worried)
							_facing = 1;

						if (sprite_index == spr_ralsei_walk_down_shock)
							_facing = 0;

						footspr = other.ra_prints[_facing];
						break;

					case "kris":
						domake = false;

						if (sprite_index == rsprite || sprite_index == dsprite || sprite_index == usprite || sprite_index == lsprite) {
							loc.x = x + 20;
							loc.y = y + 66;
							domake = true;
							_mainactor = true;
						}

						_facing = scr_actor_get_facing(sprite_index);
						footspr = other.kr_prints[_facing];
						break;
				}

				if (!_mainactor) {
					_facing = scr_actor_get_facing(sprite_index);

					if (name == "yellow") {
						footspr = other.su_prints[_facing];

						if (_facing == 1)
							loc.x += 34;
						else if (_facing == 3)
							loc.x += 20;
						else
							loc.x += 24;

						loc.y += 132;
					} else {
						domake = false;
					}
				}

				if (domake) {
					other.create_print(loc.x, loc.y, footspr, _step, _facing);
					_updated = true;
				}
			}
		}

		other.b_step[__mysandid] = _step;
	}
}
