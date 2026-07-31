event_inherited();

if (!instance_exists(obj_plat_player))
	exit;

if (!init2) {
	init2 = true;

	with (obj_slashpusher_anchor) {
		if (index == other.index) {
			other.leaves = self;
			flower = other;
			depth = other.depth;
			break;
		}
	}
}

if (global.pause_plat) {
	scr_pause_alarms();
	exit;
}

if (hp <= 0)
	exit;

if (con == 0 || con == 1) {
	if (con == 0 && y > ystart)
		con = 1;

	anim_cooldown--;
	var t = volleys[volley_index][bullet_index];

	if (t == 3 && !scr_onscreen_tolerance(self, 100))
		shottimer = shotdelay;

	if (anim_cooldown <= 0)
		image_index = 0;

	if (!is_yellow_hat_gun) {
		shottimer--;

		if (shottimer == (shotdelay - 1)) {
			if (movemarker != "") {
				with (obj_plat_movemarker) {
					if (extflag == other.movemarker) {
						other.anchorx = other.x;
						other.anchory = other.y;
						other.targetx = x;
						other.targety = y;
						other.movemarker = next_extflag;
						break;
					}
				}
			}
		}
	}

	if (shottimer > rapiddelay) {
		if (con == 0) {
			if (!is_culled) {
				if (t != 3)
					image_angle = lerp(target_angle, target_angle + 360, ease_inout_quad(clamp01((shottimer - rapiddelay) / (shotdelay - 16)), 0, 1, 1));
				else if (shottimer < (shotdelay - 8))
					image_angle = target_angle;
			} else {
				image_angle = target_angle;
			}
		} else {
			image_angle = target_angle;
		}
	} else {
	}

	if (!is_culled && t > 0 && shottimer > 0) {
		var wobble_strength = lerp(1, 0, min(shottimer / 15, 1));
		image_xscale = (sin(shottimer / 4) * 0.5 * wobble_strength) + 1.5 + (0.5 * (1 - wobble_strength));
		image_yscale = (cos(shottimer / 4) * 0.5 * wobble_strength) + 1.5 + (0.5 * (1 - wobble_strength));
	} else {
		image_xscale = 2;
		image_yscale = 2;
	}

	if (shottimer == (rapiddelay - 1))
		flowertarget = -4;

	if (shottimer < (shotdelay - 8))
		catchup_lerp = min(catchup_lerp + 0.2, 1);

	if (con == 1) {
		with (ral_hook) {
			if (!ralsei_ready) {
				other.y = scr_approach(other.y, other.ystart, 2);
				other.vspeed *= 0.9;

				if (other.y == other.ystart)
					other.con = 0;
			} else {
				other.vspeed *= 0.9;
			}
		}
	}

	if (shottimer <= 0)
		catchup_lerp = 1;

	var adjust = 0;
	var target = 912;
	var no_shoot = false;
	var has_master = instance_exists(obj_cutscene_master);

	if (has_master) {
		no_shoot = true;

		with (obj_plat_npc) {
			if (name == "kris") {
				target = self;
				adjust -= 10;
			}
		}
	}

	if ((targetindex % 3) == 0) {
		with (obj_plat_npc) {
			if (name == "susie")
				target = self;
		}
	}

	if ((targetindex % 3) == 2) {
		with (obj_plat_npc) {
			if (name == "ralsei")
				target = self;
		}
	}

	if (flowertarget != -4 && instance_exists(flowertarget))
		target_angle = lerp(target_angle, point_direction(x, y, flowertarget.x, flowertarget.y), catchup_lerp);
	else if (aiming && instance_exists(obj_plat_player))
		target_angle = lerp(target_angle, point_direction(x, y, target.x + adjust, target.y), catchup_lerp);
	else
		target_angle = lerp(target_angle, target_angle_memory, catchup_lerp);

	if ((shottimer <= 0 && !is_yellow_hat_gun) || (is_yellow_hat_gun && yellow_shoot)) {
		if (t != 3 || has_master)
			image_angle = target_angle;

		if (inactive_time <= 0 && !has_master)
			shoot_bullet();
	}
} else if (con == 1) {
	contimer++;

	if (contimer == 1)
		vspeed = 6;

	vspeed *= 0.9;
} else if (con == 2) {
	contimer++;

	if ((contimer % 4) == 0 && contimer < 61) {
		image_angle -= (angle_difference(image_angle, 0) * 0.1);

		if (contimer >= 40) {
			image_angle = random_range(-5, 5);
			shoot_bullet();
		} else {
			spawn_cakesmoke(2);
		}
	}

	if (contimer < 61) {
		var amp = min(contimer / 80, 0.5);
		image_xscale = ((sin(contimer * 2) * amp) + 2) - amp;
		image_yscale = ((cos(contimer * 2) * amp) + 2) - amp;
	} else {
		shottimer++;
		var wobble_strength = lerp(1, 0, clamp01(shottimer / 15));
		image_xscale = (sin(shottimer / 4) * 0.5 * wobble_strength) + 1.5 + (0.5 * (1 - wobble_strength));
		image_yscale = (cos(shottimer / 4) * 0.5 * wobble_strength) + 1.5 + (0.5 * (1 - wobble_strength));
		image_angle = 0;
		image_index = 0;
	}
}
