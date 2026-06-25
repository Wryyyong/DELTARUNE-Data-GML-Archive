if (orangeheartControlled) {
	if (x > (camerax() + camerawidth() + 32))
		exit;
}

var controller = 743;
siner++;
bouncebuffer--;

if (deathcon == 0 && !controller.hitstop) {
	bbox = {
		x1: bbox_left,
		x2: bbox_right,
		y1: bbox_top,
		y2: bbox_bottom
	};
	var dashing = obj_orangeheart.dashing;
	var collide = -4;

	if (isball)
		collide = collision_ellipse(bbox.x1, bbox.y1, bbox.x2, bbox.y2, obj_orangeheart, false, true);
	else
		collide = collision_rectangle(bbox.x1, bbox.y1, bbox.x2, bbox.y2, obj_orangeheart, false, true);

	collide_timer++;

	if (sprite_index == spr_spinning_petal) {
		if (can_collide)
			image_blend = c_white;
		else
			image_blend = c_gray;
	}

	if (collide_timer >= 10 && !can_collide)
		can_collide = true;

	var _height = 0;

	with (obj_orangeheart)
		_height = height;

	if (!_height) {
		if (can_collide) {
			if (instance_exists(collide)) {
				if (obj_orangeheart.dashing && breakable) {
					do_hit_event();
					do_hitstop(1);

					if (i_ex(obj_flowery_enemy))
						scr_tensionheal(tensionvalue * obj_flowery_enemy.moar_tension);

					deathcon = 1;
					deathtimer = 0;

					with (obj_orangeheart) {
						dashtimer = clamp(dashtimer - 16, 0, dashtimer);

						if (chargecon == 0 || chargecon == 3)
							chargecon = 2;
					}

					snd_play(snd_damage, 0.6, 1.4);
					snd_play(snd_paper_rise, 1, 1.75);

					with (obj_afterimage) {
						if (variable_instance_exists(id, "daddy")) {
							if (daddy == other.id)
								instance_destroy();
						}
					}
				} else if (obj_orangeheart.dashing && bounceable) {
					if (bouncebuffer <= 0) {
						hsp = 40;
						bounced = 1;

						if (up_h()) {
							additionalvsp -= 8;

							if (additionalvsp > 0)
								additionalvsp = 0;
						}

						if (down_h()) {
							additionalvsp += 8;

							if (additionalvsp < 0)
								additionalvsp = 0;
						}

						bouncebuffer = 16;
						obj_debug_orangeheartcontroller.hitstop = 1;
						obj_orangeheart.hitstop = 1;
						delay_function(doparts, 1);

						with (obj_orangeheart) {
							dashtimer = clamp(dashtimer - 16, 0, dashtimer);

							if (chargecon == 0 || chargecon == 3)
								chargecon = 2;
						}

						snd_play(snd_damage, 0.6, 1.4);
						snd_play(snd_punchweak, undefined, random_range(0.7, 0.85));

						with (obj_afterimage) {
							if (variable_instance_exists(id, "daddy")) {
								if (daddy == other.id)
									instance_destroy();
							}
						}
					}
				} else {
					with (obj_orangeheart)
						hurt(other.id);

					instance_destroy();
				}
			}
		}
	}
}

if (deathcon == 1) {
	deathtimer++;

	if (deathtimer == 3) {
		doparts();
		instance_destroy();
	}
}

if (inboundsonly) {
	if (y > boxbot) {
		y = boxbot;
		vertical_direction *= -1;
		additionalvsp = -abs(additionalvsp);
	}

	if (y < boxtop) {
		y = boxtop;
		vertical_direction *= -1;
		additionalvsp = abs(additionalvsp);
	}
}

if (!controller.hitstop) {
	y += ((vsp * vertical_direction) + additionalvsp);
	x += (hsp + additionalhsp);

	if (bounceable) {
		if (hsp > basehsp)
			hsp -= 0.4;

		additionalvsp = lerp(additionalvsp, 0, 0.05);

		if (bounced && !staybounced) {
			if (abs(hsp - basehsp) < 0.5)
				bounced = 0;
		}
	}

	hsp += fakehgrav;
}

if (bounceable) {
	if (bounced) {
		var didbreak = false;
		var _list = ds_list_create();
		var _num = collision_rectangle_list(bbox.x1, bbox.y1, bbox.x2, bbox.y2, obj_orangeheart_wall, false, true, _list, false);

		if (_num > 0) {
			for (var i = 0; i < _num; i++) {
				with (ds_list_find_value(_list, i)) {
					if (!isball && !breakable) {
						breakup();
						didbreak = true;
						instance_destroy();
					}
				}
			}
		}

		ds_list_destroy(_list);

		if (didbreak)
			snd_play(snd_break1);
	}
}

if (x < (camerax() - 40))
	instance_destroy();
