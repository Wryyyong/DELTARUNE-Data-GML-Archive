if (!init)
	exit;

var _outline = 10267098;
var _printColors = [];
var _printA = 9082309;
var _printB = 8555703;
var _dark = 8819136;
surface_set_target(sand_surface);

if (!surface_init) {
	draw_clear_alpha(_outline, 0);
	surface_init = true;
}

var _sand = id;
var _updated = false;

with (obj_mainchara) {
	var _step = floor(image_index);

	if (_step != other.kr_step) {
		if ((_step % 2) == 1) {
			var _foot = other.kr_prints[global.facing];
			other.create_print(x + 20, y + 66, _foot, _step);
			_updated = true;
		}

		other.kr_step = _step;
	}
}

with (obj_caterpillarchara) {
	var _step = floor(image_index);

	if (name == "susie" && _step != other.su_step) {
		if ((_step % 2) == 1) {
			var _foot = other.su_prints[facing[target]];
			other.create_print(x + 26, y + 84, _foot, _step);
			_updated = true;
		}

		other.su_step = _step;
	}

	if (name == "ralsei" && _step != other.ra_step) {
		if ((_step % 2) == 1) {
			var _foot = other.ra_prints[facing[target]];
			other.create_print(x + 22, y + 78, _foot, _step);
			_updated = true;
		}

		other.ra_step = _step;
	}
}

with (obj_actor) {
	if (x < (other.x - 10) || x > (other.x + sprite_width + 10) || (y + sprite_height) < (other.y - 10) || (y + sprite_height) > (other.y + sprite_height + 10))
		continue;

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
				var footspr = 7981;
				var loc = {
					x: x,
					y: y
				};

				switch (name) {
					case "susie":
						domake = false;

						if (sprite_index == rsprite || sprite_index == dsprite || sprite_index == usprite || sprite_index == lsprite) {
							loc.x = x + 26;
							loc.y = y + 84;
							domake = true;
							_mainactor = true;
						}

						var _facing = scr_actor_get_facing(sprite_index);
						footspr = other.su_prints[_facing];
						break;

					case "ralsei":
						domake = false;

						if (sprite_index == rsprite || sprite_index == dsprite || sprite_index == usprite || sprite_index == lsprite) {
							loc.x = x + 22;
							loc.y = y + 78;
							domake = true;
							_mainactor = true;
						}

						var _facing = scr_actor_get_facing(sprite_index);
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

						var _facing = scr_actor_get_facing(sprite_index);
						footspr = other.kr_prints[_facing];
						break;
				}

				if (!_mainactor) {
					switch (sprite_index) {
						case spr_yellow_walk_down:
							footspr = 4658;
							loc.x += 24;
							loc.y += 132;
							break;

						case spr_yellow_walk_up:
							footspr = 2611;
							loc.x += 24;
							loc.y += 132;
							break;

						case spr_yellow_walk_right:
							footspr = 6013;
							loc.x += 34;
							loc.y += 132;
							break;

						case spr_yellow_walk_left:
							footspr = 5204;
							loc.x += 20;
							loc.y += 132;
							break;

						default:
							domake = false;
							break;
					}
				}

				if (domake) {
					other.create_print(loc.x, loc.y, footspr, _step);
					_updated = true;
				}
			}
		}

		other.b_step[__mysandid] = _step;
	}
}

if (_updated == true) {
	gpu_set_colorwriteenable(false, false, false, true);
	gpu_set_blendmode_ext(bm_one, bm_zero);
	draw_set_alpha(0);

	for (var i = 0; i < array_length(noprint_zones); i++) {
		with (noprint_zones[i])
			draw_rectangle((x - other.x) / 2, (y - other.y) / 2, ((x - other.x) + sprite_width) / 2, ((y - other.y) + sprite_height) / 2, false);
	}

	draw_set_alpha(1);
	gpu_set_colorwriteenable(true, true, true, true);
}

surface_reset_target();
gpu_set_blendmode(bm_normal);
shader_replace_simple_set_hook(27);
draw_surface_ext(sand_surface, x, y, 2, 2, 0, c_white, 1);
shader_replace_simple_reset_hook();
gpu_set_alphatestenable(false);
gpu_set_alphatestref(1);
