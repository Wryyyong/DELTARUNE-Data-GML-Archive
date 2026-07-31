shake_x = scr_approach(shake_x, 0, 2);
shake_y = scr_approach(shake_y, 0, 2);
flash_amount = scr_approach(flash_amount, 0, 0.1);

switch (mode) {
	case 0:
		if (sprite_index == spr_pink_front_ohoho) {
			animation_time++;

			if (animation_time == 1) {
				image_index = 0;
				image_speed = 0.5;
			}

			if (animation_time == 5)
				image_speed = 0.334;

			if (animation_time == 17)
				image_speed = 0.25;
		}

		break;

	case 1:
		if (global.turntimer <= 0) {
			with (obj_growtangle) {
				image_xscale = (image_xscale * 0.75) + (maxxscale * 0.25);

				if (image_xscale > (maxxscale - 1) && image_xscale < (maxxscale + 1))
					image_xscale = maxxscale;

				image_yscale = (image_yscale * 0.75) + (maxyscale * 0.25);

				if (image_yscale > (maxyscale - 1) && image_yscale < (maxyscale + 1))
					image_yscale = maxyscale;
			}
		}

		if (air_time > 0) {
			air_time = max(0, air_time - (5.12 / air_height));

			if (air_time <= 0) {
				x = dest_x;
				y = dest_y;
				mode = 0;

				if (!instance_exists(obj_pink_curtains)) {
					sprite_index = spr_pink_idle;
					image_speed = 0.334;
				} else {
					depth += 5;
					sprite_index = spr_pink_sing;
					image_xscale = -image_xscale;
					image_index = 0;
					image_speed = 0;
					image_xscale = -image_xscale;
					pattern_time = -20;
					mode = 7;
				}

				if (global.turntimer > 0) {
					on_the_box = true;
					box_pushdown_dest = 56;

					with (obj_purplecontrols)
						can_spin = true;
				} else {
					instance_destroy();
				}
			}
		}

		break;

	case 2:
	case 3:
	case 4:
		switch (phase) {
			case 0:
				sprite_index = spr_pink_front_throw_bomb;
				image_index = 0;
				image_speed = 0;
				pattern_time = 0;

				if (mode == 2)
					ammo = 4;

				if (mode == 3)
					ammo = 2;

				if (mode == 4)
					ammo = 7;

				ds_list_clear(list_bomb);

				switch (mode) {
					case 3:
						switch (irandom(8)) {
							case 0:
								ds_list_add(list_bomb, 0, 1.5);
								break;

							case 1:
								ds_list_add(list_bomb, 0, 2);
								break;

							case 2:
								ds_list_add(list_bomb, 0, 2.5);
								break;

							case 3:
								ds_list_add(list_bomb, 0.5, 2);
								break;

							case 4:
								ds_list_add(list_bomb, 0.5, 2.5);
								break;

							case 5:
								ds_list_add(list_bomb, 0.5, 3);
								break;

							case 6:
								ds_list_add(list_bomb, 1, 2.5);
								break;

							case 7:
								ds_list_add(list_bomb, 1, 3);
								break;

							default:
								ds_list_add(list_bomb, 1.5, 3);
								break;
						}

						ds_list_shuffle(list_bomb);
						break;

					case 4:
						switch (irandom(8)) {
							case 0:
								ds_list_add(list_bomb, 0, 1.5);
								break;

							case 1:
								ds_list_add(list_bomb, 0, 2);
								break;

							case 2:
								ds_list_add(list_bomb, 0, 2.5);
								break;

							case 3:
								ds_list_add(list_bomb, 0.5, 2);
								break;

							case 4:
								ds_list_add(list_bomb, 0.5, 2.5);
								break;

							case 5:
								ds_list_add(list_bomb, 0.5, 3);
								break;

							case 6:
								ds_list_add(list_bomb, 1, 2.5);
								break;

							case 7:
								ds_list_add(list_bomb, 1, 3);
								break;

							default:
								ds_list_add(list_bomb, 1.5, 3);
								break;
						}

						ds_list_shuffle(list_bomb);
						ds_list_insert(list_bomb, 0, 0);
						ds_list_add(list_bomb, 0);
						break;

					default:
						ds_list_add(list_bomb, 0, 1, 2, 3);
						ds_list_shuffle(list_bomb);
				}

				shots = 0;
				phase++;

			case 1:
				switch (floor(image_index)) {
					case 0:
						image_index += 0.125;
						break;

					case 1:
						image_index += 0.334;
						break;

					case 2:
						image_index += 0.334;
						break;

					case 3:
						image_index += 0.5;
						break;

					case 4:
						image_index += 0.5;
						break;

					case 5:
						image_index += 0.25;
						break;

					case 6:
						image_index += 0.5;
						break;

					case 7:
						image_index += 1;
						break;

					case 8:
						image_index += 1;
						break;

					case 9:
						image_index += 1;
						break;

					case 10:
						image_index += 1;

						if (mode == 4) {
							if (image_index >= 11) {
								if (ammo_b > 0) {
									image_index = 7;

									if (!instance_exists(bigbomb_id)) {
										bigbomb_id = instance_create_depth(x + 4, y - 88, depth - 1, obj_fusebomb);

										with (bigbomb_id) {
											fuse_time = 60;
											air_time = 0;
											air_height = 0;
											mode = 1;
											inside_the_grid = false;
											x = dest_x;
											y = dest_y;
											grid_x = 1.5;
										}
									} else {
										with (bigbomb_id) {
											grow += min(other.ammo_b, 0.3);
											other.ammo_b = max(0, other.ammo_b - 0.3);
										}
									}
								}
							}
						}

						break;

					case 11:
						image_index += 1;
						break;

					case 12:
						if (instance_exists(bigbomb_id)) {
							pattern_time++;

							if (pattern_time == 20)
								snd_play(snd_pink_huh);

							if (pattern_time >= 20) {
								if ((pattern_time % 4) == 0)
									shake_x = -2;

								if ((pattern_time % 4) == 2)
									shake_x = 2;
							}
						} else if (mode != 4 || ammo >= 7 || ammo <= 1) {
							image_index += 0.167;
						} else {
							image_index += 0.5;
						}

						break;

					default:
						image_index += 0.334;

						if (image_index >= 14) {
							y -= 24;
							phase++;
						}
				}

				break;

			case 2:
				switch (floor(image_index)) {
					case 14:
						image_index += 1;

						if (image_index >= 15) {
							var _bulk = 1;

							repeat (_bulk) {
								ammo--;
								shots++;
								shots_total++;

								if (!instance_exists(bigbomb_id)) {
									snd_play(choose(snd_pink_throw, snd_pink_throw2));
									snd_play(snd_whip_throw_only);
									snd_play(snd_bump);
									var _bom = instance_create_depth((x - 60) + (ds_list_find_value(list_bomb, ammo % 4) * 40), y + 58, depth - 1, obj_fusebomb);

									with (_bom) {
										fuse_time = 40;
										air_height = 110;
										mode = 1;
										inside_the_grid = false;
										x = other.x;
										y = dest_y + 16;
										grid_x = ds_list_find_value(other.list_bomb, other.ammo % 4);
									}
								} else {
									with (bigbomb_id) {
										fuse_time = 45;
										air_time = 1;
										air_height = 20;
										mode = 1;
										x = other.x;
										dest_y += 106;
									}
								}
							}
						}

						break;

					case 15:
						if ((mode != 4 && ammo > 0) || (ammo > 0 && ammo != 1 && ammo != 5))
							image_index += 1;
						else
							image_index += 0.5;

						break;

					case 16:
					case 17:
						if ((mode != 4 && ammo > 0) || (ammo > 0 && ammo != 1 && ammo != 5)) {
							image_index += 2;

							if (image_index >= 17) {
								image_index = 3;
								y += 24;
							}
						} else {
							image_index += 0.08;

							if (image_index >= 17) {
								image_index = 2.999;
								y += 24;

								if (mode == 4 && ammo > 0) {
									ds_list_clear(list_bomb);
									ds_list_add(list_bomb, 0, 1, 2, 3);
									ds_list_shuffle(list_bomb);

									if (ammo <= 1)
										ammo_b = 1.5;

									image_index = 3;
									phase--;
								} else {
									phase++;
									pattern_time = 0;
								}
							}
						}

						break;

					case 3:
						image_index += 2;
						break;

					case 4:
						image_index += 1;
						break;

					case 5:
						image_index += 3;
						break;

					case 6:
						image_index += 2;
						break;

					case 7:
						image_index += 1;
						break;

					case 8:
						image_index += 2;
						break;

					case 9:
						image_index += 1;
						break;

					case 10:
						image_index += 3;
						break;

					case 11:
						image_index += 2;
						break;

					case 12:
						image_index += 1;
						break;

					case 13:
						image_index += 1;

						if (image_index >= 14)
							y -= 24;

						break;
				}

				break;

			case 3:
				if (sprite_index == spr_pink_front_throw_bomb) {
					switch (floor(image_index)) {
						case 1:
							image_index -= 0.25;
							break;

						case 2:
							image_index -= 0.334;
							break;
					}
				}

				pattern_time++;

				if (mode == 2) {
					if (pattern_time == 25) {
						snd_play(snd_pink_laugh_long);
						sprite_index = spr_pink_front_ohoho;
						image_index = 0;
						image_speed = 0.5;
					}

					if (pattern_time == 29)
						image_speed = 0.334;

					if (pattern_time == 41)
						image_speed = 0.25;
				}

				break;
		}

		break;

	case 5:
		var _end_the_thing = false;

		switch (phase) {
			case 0:
				if (ds_list_size(list_bomb) > 0) {
					sprite_index = spr_pink_throw_bomb;
					image_index = 0;
					image_speed = 0;
					pattern_time = 0;
					ammo_max = ds_list_size(list_bomb);

					if (grid_x < 0)
						grid_x = irandom(3);

					if (grid_y < 0)
						grid_y = irandom(3);

					if (ammo_max <= 3)
						pattern_variant = irandom(3);

					var i = 0;

					repeat (ds_list_size(list_bomb)) {
						if (ds_list_find_value(list_bomb, i) == 0)
							ammo_b = 0;
						else
							ammo_b = 1;

						ammo++;
						i++;
					}

					if (ammo_b == 0) {
						if (ammo_max >= 4) {
							switch (grid_x) {
								case 1:
									grid_x = 2;
									break;

								case 2:
									grid_x = 1;
									break;

								default:
									grid_x = 1 + irandom(1);
							}

							switch (grid_y) {
								case 1:
									grid_y = 2;
									break;

								case 2:
									grid_y = 1;
									break;

								default:
									grid_y = 1 + irandom(1);
							}

							var _list_random = ds_list_create();
							ds_list_add(_list_random, 0, 1, 2, 3);
							ds_list_shuffle(_list_random);
							i = 0;

							repeat (4) {
								switch (ds_list_find_value(_list_random, i)) {
									case 0:
										ds_list_insert(list_bomb_xy, i * 2, grid_x);
										ds_list_insert(list_bomb_xy, (i * 2) + 1, 0);
										break;

									case 1:
										ds_list_insert(list_bomb_xy, i * 2, grid_x);
										ds_list_insert(list_bomb_xy, (i * 2) + 1, 3);
										break;

									case 2:
										ds_list_insert(list_bomb_xy, i * 2, 0);
										ds_list_insert(list_bomb_xy, (i * 2) + 1, grid_y);
										break;

									default:
										ds_list_insert(list_bomb_xy, i * 2, 3);
										ds_list_insert(list_bomb_xy, (i * 2) + 1, grid_y);
								}

								i++;
							}

							ds_list_destroy(_list_random);
						} else {
							i = 0;

							repeat (ds_list_size(list_bomb)) {
								if (ammo_max <= 3) {
									ds_list_insert(list_bomb_xy, i * 2, grid_x);
									ds_list_insert(list_bomb_xy, (i * 2) + 1, grid_y);

									switch (irandom(1)) {
										case 1:
											if (pattern_variant < 2)
												grid_x += 2;
											else
												grid_x -= 2;

											if ((pattern_variant % 2) == 0)
												grid_y += 1;
											else
												grid_y -= 1;

											break;

										default:
											if (pattern_variant < 2)
												grid_x += 1;
											else
												grid_x -= 1;

											if ((pattern_variant % 2) == 0) {
												grid_y += 2;
												break;
											}

											grid_y -= 2;
									}

									if (grid_x >= 4)
										grid_x -= 4;
									else if (grid_x < 0)
										grid_x += 4;

									if (grid_y >= 4)
										grid_y -= 4;
									else if (grid_y < 0)
										grid_y += 4;
								}

								i++;
							}
						}
					}

					if (ds_list_size(list_bomb) == 1)
						ammo_doki = 2;

					shots = 0;
					phase++;
				} else if (global.turntimer <= 0) {
					_end_the_thing = true;
					break;
				}

			case 1:
				var _thrown = false;
				var _fastthrow = false;

				if (ammo_max >= 4 || (ammo_max >= 3 && (ammo + 1) < ammo_max))
					_fastthrow = true;

				if (sprite_index == spr_pink_throw_bomb) {
					switch (floor(image_index)) {
						case 0:
							image_index += 1;
							break;

						case 1:
							image_index += 0.5;
							break;

						case 2:
							image_index += 1;
							break;

						case 3:
							image_index += 0.5;
							break;

						case 4:
							if (shots <= 0) {
								if (ds_list_find_value(list_bomb, 0) == 3) {
									if (global.flag[1914] == 2) {
										if (image_index < 4.03) {
											snd_play(snd_spellcast, 0.25, 0.5);
											snd_play(snd_spellcast, 0.25, 1/3);
										}

										if (image_index < 4.33) {
											repeat (3)
												instance_create_depth(x, y - 100, depth - 1, obj_pinkchargeball);
										}
									}

									image_index += 0.03;
								} else if (ammo_b >= 1) {
									if (global.flag[1914] == 2)
										image_index += 0.06;
									else
										image_index += 0.04;
								} else if (pattern_repeat <= 0) {
									image_index += 0.167;
								} else if (pattern_repeat <= 3) {
									image_index += 0.2;
								} else {
									image_index += 0.25;
								}
							} else {
								image_index += 1;
							}

							if (image_index >= 5) {
								image_index = 5;
								_thrown = true;
							}

							break;
					}
				}

				if (sprite_index == spr_pink_throw_bomb2) {
					switch (floor(image_index)) {
						case 0:
							image_index += 2;
							break;

						case 1:
							image_index += 0.5;
							break;

						case 2:
							image_index += 1;
							break;

						case 3:
							image_index += 0.5;
							break;

						case 4:
							image_index += 1;
							break;

						case 5:
							image_index += 1;
							break;

						case 6:
							image_index += 1;
							break;

						case 7:
							image_index += 1;
							break;

						case 8:
							image_index += 1;
							break;

						case 9:
							image_index += 1;
							break;

						case 10:
							if (shots <= 0) {
								if (ds_list_find_value(list_bomb, 0) == 3)
									image_index += 0.03;
								else if (ammo_b >= 1)
									image_index += 0.04;
								else if (pattern_repeat <= 0)
									image_index += 0.167;
								else if (pattern_repeat <= 3)
									image_index += 0.2;
								else
									image_index += 0.25;
							} else {
								image_index += 1;
							}

							if (image_index >= 11) {
								image_index = 11;
								_thrown = true;
							}

							break;
					}
				}

				if (_thrown) {
					ammo--;
					shots++;
					shots_total++;
					var _box_x = camera_get_view_x(view_camera[0]) + 320;
					var _box_y = camera_get_view_y(view_camera[0]) + 240;

					if (instance_exists(obj_growtangle)) {
						_box_x = scr_get_box(4);
						_box_y = scr_get_box(5);
					}

					var _lane_distance = 40;

					if (ds_list_find_value(list_bomb, 0) == 0) {
						ammo_doki--;
						var _xx = ds_list_find_value(list_bomb_xy, 0);
						var _yy = ds_list_find_value(list_bomb_xy, 1);
						ds_list_delete(list_bomb_xy, 0);
						ds_list_delete(list_bomb_xy, 0);
						snd_play(choose(snd_pink_throw, snd_pink_throw2));
						snd_play(snd_whip_throw_only);
						ammo_b = 0;
						var _bomb = instance_create_depth((_box_x - (_lane_distance * 1.5)) + (_xx * _lane_distance), (_box_y - (_lane_distance * 1.5)) + (_yy * _lane_distance), depth - 1, obj_fusebomb);

						with (_bomb) {
							if (other.ammo_doki <= 0) {
								other.ammo_doki = 2;
								has_heart = true;
							}

							fuse_time = (55 + (other.ammo * 2)) - (other.pattern_repeat * 2);
							grid_x = _xx;
							grid_y = _yy;
							air_height = 110;
							mode = 1;
							x = other.x - 4;
							y = other.y - 88;
						}
					}

					if (ds_list_find_value(list_bomb, 0) == 1) {
						snd_play(choose(snd_pink_throw, snd_pink_throw2));
						snd_play(snd_whip_throw_only);
						ammo_b = 1;
						var _xx = choose(1, 2);
						var _yy = 1;
						var _bomb = instance_create_depth((_box_x - (_lane_distance * 1.5)) + (_xx * _lane_distance), (_box_y - (_lane_distance * 1.5)) + (_yy * _lane_distance), depth - 1, obj_fusebomb_big);

						with (_bomb) {
							fuse_time = 60;
							grid_x = _xx;
							grid_y = _yy;
							air_height = 110;
							mode = 0;
							active = 1;
							friendlyfire = true;
							x = other.x - 4;
							y = other.y - 88;
						}
					}

					if (ds_list_find_value(list_bomb, 0) == 2 || ds_list_find_value(list_bomb, 0) == 4) {
						snd_play(choose(snd_pink_throw, snd_pink_throw2));
						snd_play(snd_whip_throw_only);
						ammo_b = 1;
						var _xx = ds_list_find_value(list_bomb_xy, 0);
						var _yy = ds_list_find_value(list_bomb_xy, 1);
						ds_list_delete(list_bomb_xy, 0);
						ds_list_delete(list_bomb_xy, 0);
						var _bomb = instance_create_depth((_box_x - (_lane_distance * 1.5)) + (_xx * _lane_distance), (_box_y - (_lane_distance * 1.5)) + (_yy * _lane_distance), depth - 1, obj_fusebomb_big);

						with (_bomb) {
							fuse_time = 52 + (other.ammo * 3);
							warn_time = 28;
							grid_x = _xx;
							grid_y = _yy;
							air_height = 110;
							mode = 0;
							active = 1;

							if (ds_list_find_value(other.list_bomb, 0) == 4)
								has_heart = true;

							x = other.x - 4;
							y = other.y - 88;
						}

						y -= 2;
					}

					if (ds_list_find_value(list_bomb, 0) == 3) {
						ammo_b = 1;
						var _bomb = instance_create_depth(_box_x, _box_y, depth - 1, obj_fusebomb_big);

						with (_bomb) {
							fuse_time = 120;
							air_height = 110;
							air_time = 0;
							mode = 1;
							active = 1;
							friendlyfire = true;

							if (global.flag[1914] == 2) {
								snd_play(snd_weaponpull);
								flashbang = 1;
								bling = 18;
								bling_dir = random(1);
								scale_multiplier = 1.85;
								image_xscale *= scale_multiplier;
								image_yscale *= scale_multiplier;
							}

							x = other.x - 4;
							y = other.y - 4 - (132 * ((1 + scale_multiplier) / 2));
						}

						image_index = 4.999;
						pattern_time = 0;
						phase = 3;
						wave_speed = choose(3.85, 4.725, 5.15, 5.95);
					}

					ds_list_delete(list_bomb, 0);
				} else if (ammo > 0) {
					if (sprite_index == spr_pink_throw_bomb) {
						switch (floor(image_index)) {
							case 5:
								image_index += 1;
								break;

							case 6:
								image_index += 1;
								break;

							case 7:
								image_index += 1;
								break;

							case 8:
							case 9:
								image_index += 1;

								if (image_index >= 9) {
									if (_fastthrow)
										image_index = 4;
									else
										image_index = 3;
								}

								break;
						}
					}

					if (sprite_index == spr_pink_throw_bomb2) {
						switch (floor(image_index)) {
							case 11:
								image_index += 1;
								break;

							case 12:
								image_index += 1;
								break;

							case 13:
								image_index += 1;
								break;

							case 14:
							case 15:
								image_index += 1;

								if (image_index >= 15) {
									if (_fastthrow)
										image_index = 4;
									else
										image_index = 3;
								}

								break;
						}
					}
				} else {
					var _skipspd = 0;

					if (ds_list_size(list_bomb) > 0)
						_skipspd = 1;

					if (sprite_index == spr_pink_throw_bomb) {
						switch (floor(image_index)) {
							case 5:
								image_index += 1;
								break;

							case 6:
								image_index += 1;
								break;

							case 7:
								image_index += max(_skipspd, 0.5);
								break;

							case 8:
							case 9:
								image_index += 0.2;

								if (image_index >= 9 || _skipspd >= 1) {
									image_index = 2.999;
									phase++;
								}

								break;
						}
					}

					if (sprite_index == spr_pink_throw_bomb2) {
						switch (floor(image_index)) {
							case 11:
								image_index += 1;
								break;

							case 12:
								image_index += 1;
								break;

							case 13:
								image_index += max(_skipspd, 0.5);
								break;

							case 14:
							case 15:
								image_index += 0.2;

								if (image_index >= 15 || _skipspd >= 1) {
									image_index = 2.999;
									phase++;
								}

								break;
						}
					}
				}

				break;

			case 2:
				if (ds_list_size(list_bomb) > 0) {
					sprite_index = spr_pink_idle;
					image_index = 0;
					image_speed = 0.334;
					pattern_repeat++;
					phase = 0;
				} else {
					switch (floor(image_index)) {
						case 2:
							image_index -= 0.5;
							break;

						default:
							image_index -= 0.334;

							if (image_index < 1) {
								sprite_index = spr_pink_idle;
								image_index = 0;
								image_speed = 0.334;
								pattern_repeat++;
								phase = 0;
							}

							break;
					}
				}

				break;

			case 3:
				if (sprite_index == spr_pink_throw_bomb) {
					pattern_time++;

					switch (pattern_time) {
						case 20:
							snd_play(snd_pink_trip, 1, 0.99);
							break;

						case 46:
							snd_play(snd_pink_trip, 1, 1.02);
							break;

						case 68:
							snd_play(snd_pink_trip, 1, 1.05);
							break;

						case 86:
							snd_play(snd_pink_trip, 1, 1.1);
							break;

						case 100:
							snd_play(snd_pink_trip, 1, 1.2);
							break;

						case 112:
							snd_play(snd_pink_trip, 1, 1.3);
							break;
					}

					if (pattern_time >= 10) {
						var _sweat = instance_create_depth(x + 4 + (irandom(2) * 2), (y - 52) + (irandom(2) * 2), depth - 1, obj_sweatdrop);

						with (_sweat) {
							direction = 360 + random(60);
							speed = 2 + random(5);
						}
					}

					if (pattern_time >= 20) {
						var _endspeed = 1;
						var _bomb_scale = 1;

						with (obj_fusebomb_big) {
							if (mode == 1) {
								_bomb_scale = scale_multiplier;

								if (fuse_time <= 25)
									_endspeed = clamp(((fuse_time / 25) * 2) - 1, 0, 1);
							}
						}

						var _pattime = pattern_time - 20;

						if (_pattime >= 30)
							shake_x = choose(-2, 0, 2);

						wave_angle += (1 + ((min(_pattime, 20) / 10) * wave_speed * _endspeed));

						if (wave_angle >= 360)
							wave_angle -= 360;

						if (instance_exists(obj_growtangle)) {
							var _dx = scr_get_box(4) + 198 + lengthdir_x(6, (wave_angle * 8) % 360);
							var _dy = scr_get_box(5) + 34 + lengthdir_y(96, wave_angle) + _pattime + (136 * ((_bomb_scale - 1) / 2));
							var _ratio = clamp(_pattime / 30, 0, 1) * 0.5;
							x = (x * (1 - _ratio)) + (_dx * _ratio);
							y = (y * (1 - _ratio)) + (_dy * _ratio);
						}
					}

					switch (floor(image_index)) {
						case 2:
						case 3:
							if (pattern_time >= 30)
								image_index += 0.25;
							else if (pattern_time >= 5)
								image_index += 1;

							if (image_index >= 4)
								image_index = 4.999;

							break;

						case 4:
						case 5:
							if (pattern_time >= 30)
								image_index -= 0.25;
							else if (pattern_time >= 5)
								image_index -= 0.5;

							if (image_index < 4)
								image_index = 3;

							break;
					}
				}

				break;

			default:
				if (global.turntimer <= 0)
					_end_the_thing = true;
		}

		if (_end_the_thing) {
			if (sprite_index == spr_pink_front_burnt || sprite_index == spr_pink_front_surprised) {
				on_the_box = false;
				box_pushdown_dest = 0;
				mode = 1;
				air_height = 40;
				air_time = 1;
				sprite_index = spr_pink_ball;
				image_speed = 1;
				image_xscale = -abs(image_xscale);
				dest_x = start_x;
				dest_y = start_y;
			} else {
				instance_destroy();
			}
		}

		break;

	case 6:
		on_the_box = false;

		if ((x < dest_x && (x - hspeed) >= dest_x) || (x > dest_x && (x - hspeed) <= dest_x))
			hspeed = hspeed / 2;

		if (y >= dest_y) {
			y = dest_y;
			vspeed = 0;
			hspeed = scr_approach(hspeed, dest_x - x, 1.25);
		} else {
			vspeed += 1.5;
			hspeed = scr_approach(hspeed, dest_x - x, 0.75);
		}

		x = clamp(x, dest_x - 56, dest_x + 56);

		if (global.turntimer <= 0) {
			on_the_box = false;
			box_pushdown_dest = 0;
			mode = 1;
			air_time = 1;
			sprite_index = spr_pink_ball;
			image_speed = 1;
			image_xscale = -abs(image_xscale);
			dest_x = start_x;
			dest_y = start_y;
		}

		if (abs(hspeed) < 0.01 && vspeed >= 0) {
			sprite_index = spr_pink_front_surprised;
			image_index = 0;
			image_speed = 0;
			shake_x = -2 + irandom(4);
		} else {
			sprite_index = spr_pink_run;
			image_speed = 1;
		}

		break;

	case 7:
		if (phase == 0) {
			if (hspeed == 0)
				hspeed = choose(-1, 1) * (1 + random(1));

			if (sprite_index == spr_pink_sing || sprite_index == spr_pink_sing_idle) {
				if (sign(image_xscale) != -sign(hspeed)) {
					sprite_index = spr_pink_sing_turn;
					image_index = 0;
					image_speed = 0;
				}
			}

			if (sprite_index == spr_pink_sing_turn) {
				x -= hspeed;
				var _spd = 0.334;

				if (image_index < (2 - _spd)) {
					image_index += _spd;
				} else {
					image_xscale = -image_xscale;
					sprite_index = spr_pink_sing;
					image_index = 0;
					image_speed = 0;
				}
			} else if (sprite_index == spr_pink_sing || sprite_index == spr_pink_sing_idle) {
				if (instance_exists(obj_growtangle)) {
					var _boost = x - scr_get_box(4);
					x -= (_boost / 64);

					if ((hspeed < 0 && x < (scr_get_box(4) - 80)) || (hspeed > 0 && x > (scr_get_box(4) + 80)))
						x -= (_boost / 64);
				}

				image_index += 0.334;

				if (image_index >= image_number)
					image_index -= image_number;
			}

			pattern_time++;

			if (pattern_time == 1) {
				with (obj_pink_curtains) {
					if (phase == 0 && pattern_time <= 0)
						pattern_time = 1;
				}
			}

			if (pattern_time >= 35) {
				hspeed = 0;
				phase = 1;
				pattern_time = 0;
			}
		} else if (phase == 1) {
			pattern_time++;

			if (sprite_index == spr_pink_sing || sprite_index == spr_pink_sing_idle) {
				var _frame_old = image_index;
				image_index += 0.25;

				if (image_index >= image_number)
					image_index -= image_number;
			} else if (sprite_index == spr_pink_sing_turn) {
				var _spd = 0.25;

				if (image_index < (2 - _spd)) {
					image_index += _spd;
				} else {
					image_xscale = -image_xscale;
					sprite_index = spr_pink_sing;
					image_index = 0;
					image_speed = 0;
				}
			}

			if (pattern_time >= 60) {
				hspeed = choose(-1, 1) * (1 + random(3));

				if ((hspeed < 0 && x < (scr_get_box(4) - 20)) || (hspeed > 0 && x > (scr_get_box(4) + 20)))
					hspeed = -hspeed;

				phase = 0;
				pattern_time = 0;
			}
		}

		break;
}

if (instance_exists(obj_pinkbombexplosion)) {
	var _gy = 0;

	repeat (6) {
		var _gx = 0;

		repeat (4) {
			var _burn = collision_point(x + ((-2 + _gx) * 16) + 8, y + 4 + ((-3 + _gy) * 16) + 8, obj_pinkbombexplosion, 1, 1);

			if (_burn != -4) {
				if (_burn.friendlyfire == true) {
					if (_burn.image_xscale >= 4) {
						ds_list_set(list_burnt, (_gy * 4) + _gx, 1);

						if (sprite_index == spr_pink_throw_bomb || sprite_index == spr_pink_throw_bomb2) {
							if (image_index >= 3)
								y -= 24;
						}

						snd_stop(snd_pink_laugh_long);
						snd_stop(snd_pink_trip);
						sprite_index = spr_pink_front_surprised;
						phase = 99;
					}
				}
			}

			_gx++;
		}

		_gy++;
	}
}

var _sounded = false;
var _getheart;

do {
	_getheart = collision_circle(x, y, 40, obj_audienceheart, 1, 1);

	if (_getheart >= 0) {
		if (!_sounded) {
			_sounded = true;
			snd_play(snd_coin, 0.5, 1);
		}

		flash_amount = 1;

		with (_getheart) {
			var _dokidir = point_direction(other.x, other.y, x - hspeed, y - vspeed);

			if (_dokidir < 90)
				_dokidir += 360;

			_dokidir = clamp(_dokidir, 225, 315);
			var _heart = instance_create_depth(x, y, depth, obj_dokiheart);

			with (_heart) {
				tension_value = 1;
				mode = 1;
				image_xscale = 1;
				image_yscale = 1;
				direction = _dokidir;
				speed = 13.4;
				friction = 1;
			}

			instance_destroy();
		}
	}
} until (_getheart < 0);

if (sprite_index == spr_pink_laugh) {
	animation_time++;

	if (animation_time == 0) {
		image_index = 0;
		image_speed = 0.5;
	}

	if (animation_time == 4)
		image_speed = 0.334;

	if (animation_time == 16)
		image_speed = 0.25;
}

if (on_the_box) {
	if (global.turntimer <= 0) {
		on_the_box = false;
		box_pushdown_dest = 0;
		mode = 1;
		air_time = 1;
		sprite_index = spr_pink_ball;
		image_speed = 1;
		image_xscale = -abs(image_xscale);
		dest_x = start_x;
		dest_y = start_y;
	}
}

var _box_movement = box_pushdown_real;
box_pushdown_real = scr_approach(box_pushdown_real, box_pushdown_dest, (abs(box_pushdown_dest - box_pushdown_real) / 6) + 0.2);
_box_movement = box_pushdown_real - _box_movement;

if (on_the_box)
	y += _box_movement;

dest_y += _box_movement;

with (obj_growtangle)
	y = other.box_y_original + other.box_pushdown_real;

with (obj_purplecontrols) {
	y += _box_movement;
	tire_y += _box_movement;
}

with (obj_heart)
	y += _box_movement;

with (obj_bulletparent)
	y += _box_movement;

with (obj_dokiheart)
	y += _box_movement;
