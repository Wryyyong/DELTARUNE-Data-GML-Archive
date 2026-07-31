with (obj_dmgwriter)
	depth -= 10;

speaker_scale[0] = 0.2 + (speaker_scale[0] * 0.8);
speaker_scale[1] = 0.2 + (speaker_scale[1] * 0.8);
speaker_cycle += 36;

if (speaker_cycle >= 360) {
	speaker_cycle -= 360;
	speaker_scale[0] = 1.15;
	speaker_scale[1] = 1.15;
	speaker_phase++;

	if (speaker_phase >= 8)
		speaker_phase = 0;
}

if (closed > 0) {
	closed -= 0.05;

	if (closed <= 0) {
		closed = 0;
		i = 0;

		repeat (14) {
			curtain_sway[i] = 2 + (i * 1);
			curtain_angle[i] = 0;
			i++;
		}
	}
}

var i = 0;

repeat (14) {
	curtain_sway[i] += (0.5 - lengthdir_y(0.5, 270 + curtain_angle[i])) * sign(-curtain_angle[i]) * 2;
	curtain_sway[i] = scr_approach(curtain_sway[i], 0, 0.25);
	curtain_angle[i] = curtain_angle[i] + curtain_sway[i];
	curtain_angle[i] = scr_approach(curtain_angle[i], 0, max(0, 1 - abs(curtain_sway[i])));
	i++;
}

switch (phase) {
	case 0:
		if (ammo > 0) {
			if (pattern_time >= 1) {
				ammo--;
				pattern_time = 90;

				if (ds_list_size(l_patterns) <= 0) {
					if (pattern_repeat == 0 && difficulty <= 0) {
						if (irandom(1) == 0)
							ds_list_add(l_patterns, 4, 1, 5, 2, 0);
						else
							ds_list_add(l_patterns, 4, 2, 5, 1, 0);

						ds_list_add(l_timings, 80, 40, 40, 60);
					} else {
						switch (irandom(3)) {
							case 0:
								ds_list_add(l_patterns, 3, 1, 5, 2, 0);
								break;

							case 1:
								ds_list_add(l_patterns, 3, 2, 5, 1, 0);
								break;

							case 2:
								ds_list_add(l_patterns, 3, 1, 2, 5, 0);
								break;

							case 3:
								ds_list_add(l_patterns, 3, 2, 1, 5, 0);
								break;
						}

						ds_list_add(l_timings, 90, 60, 60, 90);
					}
				}

				var _shootorder_variant = irandom(3);

				switch (ds_list_find_value(l_patterns, 0)) {
					case 0:
						i = 4;

						repeat (3) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i++;
						}

						i = 7;

						repeat (14) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i++;
						}

						i = audience_number - 3;

						repeat (3) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i++;
						}

						if (difficulty <= 0)
							_shootorder_variant = 2;

						break;

					case 1:
						i = 0;

						repeat (7) {
							if (i >= 2) {
								ds_list_add(l_audience_showup, i);
								audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							}

							i++;
						}

						i += 1;

						repeat (4) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i += 2;
						}

						_shootorder_variant = 1;
						break;

					case 2:
						i = 21;

						repeat (7) {
							if (i >= 23) {
								ds_list_add(l_audience_showup, i);
								audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							}

							i++;
						}

						i = 19;

						repeat (4) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i -= 2;
						}

						_shootorder_variant = 0;
						break;

					case 3:
						var _dice = 1 + irandom(audience_number - 2 - 1);

						repeat (13) {
							_dice += (1 + irandom(audience_number - 2 - 2));

							if (_dice >= 21)
								_dice++;

							if (_dice >= audience_number)
								_dice -= (audience_number - 2);

							if (ds_list_find_index(l_audience_showup, _dice) >= 0) {
								do {
									_dice++;

									if (_dice >= 21)
										_dice++;

									if (_dice >= audience_number)
										_dice -= (audience_number - 2);
								} until (ds_list_find_index(l_audience_showup, _dice) < 0);
							}

							ds_list_add(l_audience_showup, _dice);
							audience_hitbox[_dice] = instance_create(x, y, obj_audience_hitbox);
						}

						if (difficulty <= 0)
							_shootorder_variant = 3;

						break;

					case 4:
						i = 9;

						repeat (4) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i++;
						}

						i = 15;

						repeat (4) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i++;
						}

						if (difficulty <= 0)
							_shootorder_variant = 3;

						break;

					case 5:
						i = 10;

						repeat (8) {
							ds_list_add(l_audience_showup, i);
							audience_hitbox[i] = instance_create(x, y, obj_audience_hitbox);
							i++;
						}

						if (difficulty <= 0)
							_shootorder_variant = 3;

						break;
				}

				ds_list_delete(l_patterns, 0);
				ds_list_sort(l_audience_showup, true);
				i = ds_list_size(l_audience_showup);

				repeat (ds_list_size(l_audience_showup)) {
					i--;

					if (ds_list_find_value(l_audience_showup, i) >= 21) {
						ds_list_add(l_audience_showup, ds_list_find_value(l_audience_showup, i));
						ds_list_delete(l_audience_showup, i);
					}
				}

				var _haters;

				if (!(global.flag[1914] == 2)) {
					switch (pattern_repeat) {
						case 0:
						case 1:
						case 2:
						case 3:
							_haters = 1;
							break;

						default:
							_haters = 4;
					}
				} else {
					switch (pattern_repeat) {
						case 0:
							_haters = 1;
							break;

						case 1:
							_haters = 2;
							break;

						case 2:
							_haters = 2;
							break;

						case 3:
							_haters = 3;
							break;

						default:
							_haters = 7;
					}
				}

				i = 0;

				repeat (ds_list_size(l_audience_showup)) {
					if (difficulty > 0 && i < _haters)
						ds_list_add(l_audience_hater, 1);
					else
						ds_list_add(l_audience_hater, 0);

					switch (_shootorder_variant) {
						case 0:
							ds_list_add(l_audience_shoottime, floor(i * 1.5));
							break;

						case 1:
							ds_list_add(l_audience_shoottime, floor((ds_list_size(l_audience_showup) - i) * 1.5));
							break;

						case 3:
							ds_list_add(l_audience_shoottime, floor(i * 1));
							break;
					}

					i++;
				}

				switch (_shootorder_variant) {
					case 2:
						i = 0;
						var _delay = 3;

						repeat (audience_number) {
							if (ds_list_find_index(l_audience_showup, i) >= 0) {
								if (i < (audience_number / 2))
									ds_list_add(l_audience_shoottime, floor(((audience_number / 2) - i) * _delay));
								else if (i < 21)
									ds_list_add(l_audience_shoottime, floor((i - (audience_number / 2)) * _delay));
								else
									ds_list_add(l_audience_shoottime, floor((i - (audience_number / 2) - 3) * _delay));
							}

							i++;
						}

						break;

					case 3:
						ds_list_shuffle(l_audience_shoottime);
						break;
				}

				ds_list_shuffle(l_audience_hater);
				audience_popout = 0;
				hater_popout = 0;
				i = 0;

				repeat (audience_number) {
					var _dummy = ds_list_find_index(l_audience_showup, i);

					if (_dummy >= 0) {
						if (instance_exists(audience_hitbox[i])) {
							audience_hitbox[i].visible = 0;
							audience_hitbox[i].audience_y = ds_list_find_value(l_audience_y, i);
							audience_hitbox[i].audience_angle = ds_list_find_value(l_audience_angle, i);
							audience_hitbox[i].audience_sway = ds_list_find_value(l_audience_sway, i);
							audience_hitbox[i].audience_shoottime = ds_list_find_value(l_audience_shoottime, _dummy);
							audience_hitbox[i].audience_hater = ds_list_find_value(l_audience_hater, _dummy);
							var _popout, _curtainpeek;

							if (ds_list_find_value(l_audience_hater, _dummy) == 0) {
								var _jump = 10;
								_popout = 0;
								_curtainpeek = 0;
							} else {
								var _jump = 5;
								_popout = 0;
								_curtainpeek = 6;
							}

							if (i < 3) {
								audience_hitbox[i].x = ((x + 10) - 160) + _popout + _curtainpeek;
								audience_hitbox[i].y = y + 12 + (i * 24);
								audience_hitbox[i].image_angle = 270;
							} else if (i < 7) {
								audience_hitbox[i].x = (x - 160) + _popout;
								audience_hitbox[i].y = y + 12 + (i * 24);
								audience_hitbox[i].image_angle = 270;
							} else if (i < 21) {
								audience_hitbox[i].x = x + ((i - 6.5 - 7) * 24);
								audience_hitbox[i].y = (y + 170) - _popout;
							} else if (i < 24) {
								audience_hitbox[i].x = ((x - 10) + 164) - _popout - _curtainpeek;
								audience_hitbox[i].y = y + 12 + ((i - 21) * 24);
								audience_hitbox[i].image_angle = 90;
							} else {
								audience_hitbox[i].x = (x + 164) - _popout;
								audience_hitbox[i].y = y + 12 + ((i - 21) * 24);
								audience_hitbox[i].image_angle = 90;
							}

							audience_hitbox[i].start_x = audience_hitbox[i].x;
							audience_hitbox[i].start_y = audience_hitbox[i].y;

							with (audience_hitbox[i]) {
								var _jump;

								if (audience_hater == 0) {
									_jump = 10;
									_popout = audience_popout;
									_curtainpeek = 0;
								} else {
									_jump = 5;
									_popout = hater_popout;
									_curtainpeek = 6;
								}

								if (image_angle == 270) {
									x = start_x + abs(lengthdir_y(_jump, audience_y)) + _popout;
									y = start_y;
								} else if (image_angle == 0) {
									x = start_x;
									y = start_y - abs(lengthdir_y(_jump, audience_y)) - _popout;
								} else if (image_angle == 90) {
									x = start_x - abs(lengthdir_y(_jump, audience_y)) - _popout;
									y = start_y;
								}
							}
						}
					}

					i++;
				}

				if (ds_list_size(l_timings) > 0) {
					pattern_time = ds_list_find_value(l_timings, 0);
					ds_list_delete(l_timings, 0);
				}

				phase++;
			}
		}

		break;

	case 1:
		audience_popout = -0.1;
		phase++;
		break;

	case 2:
		pattern_time--;

		if (pattern_time <= 0) {
			ds_list_clear(l_audience_showup);
			ds_list_clear(l_audience_hater);
			ds_list_clear(l_audience_shoottime);
			pattern_time = 1;
			phase = 0;
			pattern_repeat++;
		}

		break;
}
