dialogueboxcolorcurrent = dialogueboxcolorstart;
choiceselectioncolorcurrent = choiceselectioncolorstart;

if (whiteflash > 0)
	whiteflash = max(0, whiteflash - 0.25);

switch (pattern) {
	case 1:
		var _node_dist = 54;

		if (timer < 0) {
			x = dest_x;
			y = dest_y + lengthdir_y(_node_dist + 8, pattern_dir);
		}

		pattern_dir += 4;

		if (pattern_dir >= 360)
			pattern_dir -= 360;

		break;

	case 2:
		if (timer < 0) {
			if (pattern_dir > 90 && pattern_dir < 270)
				x = camerax() + 640 + 64;
			else
				x = camerax() - 64;

			x += lengthdir_x(288, pattern_dir);
			y = dest_y;
		}

		pattern_dir += 1.5;

		if (pattern_dir >= 360)
			pattern_dir -= 360;

		break;

	case 3:
		if (timer < 0 && instance_exists(node_id)) {
			var _hits = 0;

			with (obj_purplecontrols)
				_hits = hits;

			var _travel_speed = min(4 + (life_time / 2), clamp(15 - ((_hits - 1) * 0.75), 12, 15));
			var _move_amount = min(_travel_speed, max(1, point_distance(x, y, node_id.dest_x, node_id.dest_y)));
			var _dir = point_direction(x, y, node_id.dest_x, node_id.dest_y);
			x += lengthdir_x(_move_amount, _dir);
			y += lengthdir_y(_move_amount, _dir);
			var _overtravel = _travel_speed - heart_travel;
			heart_travel -= _move_amount;

			if (heart_travel <= 0) {
				heart_travel = 0;
				var i = 0;
				var _found_it = false;

				with (node_id) {
					repeat (4) {
						if (instance_exists(child[i]) && draw_connection[i] == true) {
							_found_it = true;
							other.node_id = child[i];
							break;
						}

						i++;

						if (i >= 4)
							i -= 4;
					}
				}

				if (_found_it) {
					if (instance_exists(node_id)) {
						heart_travel = point_distance(x, y, node_id.dest_x, node_id.dest_y);

						if (_overtravel > 0) {
							_move_amount = min(_overtravel, max(1, point_distance(x, y, node_id.dest_x, node_id.dest_y)));
							_dir = point_direction(x, y, node_id.dest_x, node_id.dest_y);
							x += lengthdir_x(_move_amount, _dir);
							y += lengthdir_y(_move_amount, _dir);
							heart_travel -= _move_amount;
						}
					}
				} else {
					instance_destroy();
				}
			}
		}

		break;
}

if (timer >= 0) {
	timer++;
	var _questiondowntime = 10;
	var _nextpatterntime = 50;

	if (timer >= 3 && timer < _nextpatterntime) {
		with (obj_heart) {
			other.x = (other.x * 0.5) + ((x + 9) * 0.5);
			other.y = (other.y * 0.5) + ((y + 9) * 0.5);
		}
	}

	if (mode == 1) {
		timer++;
		var c_lime2 = merge_color(darkpink, c_white, 0.5);

		if (timer < 4) {
			dialogueboxcolor = merge_color(dialogueboxcolorcurrent, c_lime2, timer / 4);
			choiceselectioncolor = merge_color(choiceselectioncolorcurrent, darkpink, timer / 4);
		}

		if (timer >= 4 && timer < 8) {
			dialogueboxcolor = merge_color(c_lime2, dialogueboxcolorcurrent, (timer - 3) / 4);
			choiceselectioncolor = merge_color(darkpink, choiceselectioncolorcurrent, (timer - 3) / 4);
		}

		if (timer >= _nextpatterntime) {
			with (obj_pinknode)
				instance_destroy();

			with (obj_dokiheart)
				instance_destroy();

			with (obj_dbulletcontroller)
				difficulty++;

			with (obj_purplecontrols) {
				hits = 0;
				difficulty++;
				can_move = true;
				made = 0;
			}

			instance_destroy();
		}
	} else if (mode == 0) {
		timer++;

		if (timer == 1) {
			show_circle1 = 2;

			if (obj_pink_enemy.datecount > 1)
				show_circle2 = 2;

			hero_state = "choose";
		}

		if (timer < 4) {
			dialogueboxcolor = merge_color(dialogueboxcolorcurrent, c_red, timer / 4);
			choiceselectioncolor = merge_color(choiceselectioncolorcurrent, c_red, timer / 4);
		}

		if (timer >= 4 && timer < 7) {
			dialogueboxcolor = merge_color(c_red, dialogueboxcolorcurrent, (timer - 3) / 4);
			choiceselectioncolor = merge_color(c_red, choiceselectioncolorcurrent, (timer - 3) / 4);
		}

		if (timer == (10 + _questiondowntime)) {
			if (instance_exists(obj_date_controller)) {
				with (obj_date_controller)
					event_user(0);
			} else {
				scr_shakescreen();
				snd_stop(snd_hurt1);
				snd_play(snd_hurt1);
				global.inv = global.invc * 40;
			}

			var _checkpoint_node = -4;

			with (obj_pinknode) {
				if (checkpoint == 2) {
					_checkpoint_node = id;
					break;
				}
			}

			if (_checkpoint_node != -4) {
				timer = -1;
				var _checkpoint_is_free = true;

				with (obj_pinknodeact) {
					if (_checkpoint_node.darkify == 0) {
						if (pattern == 3)
							instance_destroy();
					}

					active = 1;

					if (mode == 1) {
						if (mother == _checkpoint_node)
							_checkpoint_is_free = false;
					}
				}

				with (obj_purplecontrols) {
					hits++;

					if (_checkpoint_is_free)
						node_id = _checkpoint_node;

					can_move = true;
				}

				if (_checkpoint_is_free) {
					with (obj_heart) {
						var _dir = point_direction(x + 9, y + 9, _checkpoint_node.x, _checkpoint_node.y);
						var _dist = point_distance(x + 9, y + 9, _checkpoint_node.x, _checkpoint_node.y);

						do {
							var _trail = instance_create_depth(_checkpoint_node.x - lengthdir_x(_dist, _dir) - 9, _checkpoint_node.y - lengthdir_y(_dist, _dir) - 9, 0, obj_pinktrail);
							_trail.direction = _dir;
							_trail.speed = 1;
							_dist -= 22;
						} until (_dist <= 2);

						x = _checkpoint_node.x - 9;
						y = _checkpoint_node.y - 9;
					}
				}

				if (pattern == 3) {
					active = 0;
					instance_destroy();
				}
			} else {
				with (obj_pinknode)
					instance_destroy();

				with (obj_pinknodeact)
					instance_destroy();

				with (obj_dokiheart)
					instance_destroy();

				with (obj_purplecontrols) {
					hits++;
					can_move = true;
					made = 0;
				}
			}
		}
	}
}

if (active == 1) {
	var _boxw = 48;
	var _boxh = 32;
	var _heart = collision_rectangle(x - (_boxw / 2), y - (_boxh / 2), x + (_boxw / 2), y + (_boxh / 2), obj_heart, 1, 1);

	if (_heart >= 0 && (global.inv < 0 || mode == 1)) {
		with (obj_purplecontrols)
			can_move = false;

		switch (mode) {
			case 0:
				snd_stop(snd_coin);
				snd_stop(snd_error);
				snd_play(snd_error);
				whiteflash = 1;
				break;

			case 1:
				snd_stop(snd_coin);
				snd_stop(snd_error);
				snd_play(snd_coin);
				whiteflash = 1;

				with (obj_pinknodeact) {
					mother = -4;
					node_id = -4;
					pattern = 0;
					fading_away = 0;
				}

				with (obj_date_controller)
					changecolorcon = 1;

				break;
		}

		with (obj_pinknodeact)
			active = 0;

		timer = 0;
	}
}

life_time++;

switch (mode) {
	case 1:
		image_alpha = min(image_alpha + 0.5, 1);
		break;

	default:
		image_alpha = min(image_alpha + 0.2, 1);
}

if (fading_away >= 0) {
	fading_away += 1;

	if (fading_away < 4)
		image_alpha = 1;
	else
		image_alpha = clamp((1 / (1 + ((fading_away - 4) * 0.1))) - ((fading_away - 4) * 0.01), 0, 1);

	if (fading_away >= 40 && mode != 1)
		instance_destroy();
}
