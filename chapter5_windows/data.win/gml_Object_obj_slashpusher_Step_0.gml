event_inherited();

if ((instance_exists(obj_plat_game) && obj_plat_game.hitstop > 0) || global.pause_plat)
	exit;

bulb_hitstop--;

if (!init2) {
	init2 = true;

	with (obj_slashpusher_anchor) {
		if (index == other.index) {
			if (!variable_instance_exists(id, "y_plat")) {
				other.init2 = false;
				break;
			}

			other.leaves = self;
			flower = other;
			other.depth = depth;

			if (other.force_yplat) {
				var move = y_plat - y_ow;
				other.y_plat = other.y_ow + move + 60;
			}

			break;
		}
	}

	if (instance_exists(leaves)) {
		var dist = point_distance(leaves.x, leaves.y, x, y);
		var distx = orb_x - leaves.x;
		var disty = orb_y - leaves.y;
		var ang = 90 + leaves.image_angle;
		var previous_point_x = leaves.x;
		var previous_point_y = leaves.y;

		for (var i = 0; i < (dist - 1); i += 1) {
			var t = i / dist;
			var newpoint_x = leaves.x + (stem_ease_x(t, 0, 1, 1) * distx);
			var newpoint_y = leaves.y + (stem_ease_y(t, 0, 1, 1) * disty);
			var _pdist = point_distance(previous_point_x, previous_point_y, newpoint_x, newpoint_y);

			if (_pdist >= orb_density) {
				previous_point_x = newpoint_x;
				previous_point_y = newpoint_y;
				array_push(arc_increments, t);
			}

			cull_buffer_left = max(cull_buffer_left, bbox_left - (newpoint_x - 20));
			cull_buffer_right = max(cull_buffer_right, (newpoint_x + 20) - bbox_right);
			cull_buffer_top = max(cull_buffer_top, bbox_top - (newpoint_y - 20)) + vertical_cull_buffer_add;
			cull_buffer_bottom = max(cull_buffer_bottom, (newpoint_y + 20) - bbox_bottom) + vertical_cull_buffer_add;
		}
	}

	if (pendulum_freq > 0) {
		cull_buffer_left = max(cull_buffer_left, 140);
		cull_buffer_right = max(cull_buffer_right, 140);
	}
}

if (is_culled)
	exit;

if (!global.pause_plat) {
	if (disabled)
		disabled_lerp = scr_approach(disabled_lerp, 1, 0.1);
	else
		disabled_lerp = scr_approach(disabled_lerp, 0, 0.1);

	hitcooldown -= 1;
	var lerpvar = 0;
	var lerpstrength = 0;
	var lerpmax = 0;

	if (move_mode || pendulum_freq > 0) {
		lerpmax = 40;
	} else {
		lerpmax = 80;

		if (draw_yellow)
			lerpmax = 60;
	}

	if (lerptimer > 0) {
		lerptimer++;
		var len = 32;
		lerpstrength = lerp(lerpmax, 0, lerptimer / len);

		if (lerptimer < len)
			lerpvar = sin(((lerptimer / (len / 6)) * pi) / 2);

		if (lerptimer == len)
			lerptimer = 0;
	} else {
		anchorx = x;
		anchory = y;
	}

	if (!move_mode) {
		x = anchorx + lengthdir_x(lerpvar * lerpstrength, lerpdirection);
		y = anchory + lengthdir_y(lerpvar * lerpstrength, lerpdirection);
	} else if (!continuous_mode) {
		x += move_speed;

		if (vspeed == 0)
			y = anchory + lengthdir_y(lerpvar * lerpstrength, lerpdirection);
		else
			y += move_speed;
	} else {
		y = anchory + lengthdir_y(lerpvar * lerpstrength, lerpdirection);
		x += continuous_speed;
		continuous_movetime++;

		if (continuous_movetime >= continuous_duration) {
			continuous_speed = -continuous_speed;
			continuous_movetime = 0;
		}
	}

	if (!disabled && player_slashable && instance_exists(obj_plat_hbx) && instance_exists(obj_plat_player)) {
		if (obj_plat_player.y < (y - 20)) {
			if (place_meeting(x, y - 20, obj_plat_hbx))
				event_user(0);
		}
	}

	with (obj_plat_game) {
		if (!paused) {
			if (other.lifetime > -1) {
				other.lifetime--;

				if (other.lifetime == 0)
					instance_destroy(other);
			}
		}
	}
}

if (closed && closed_state == 0 && !global.pause_plat) {
	if (closed_timer <= 0) {
		closed_state = 1;
		su_act.blocked = false;
		sprite_index = spr_plat_slashpusher_semiclosed;
	}
}

if (pendulum_angle != 0 && pendulum_freq != 0 && instance_exists(leaves)) {
	var amp = point_distance(leaves.xstart, leaves.ystart, xstart, ystart);
	pendulum_timer++;
	var myangle = 270 + (pendulum_angle * sin((pendulum_freq * pendulum_timer) + degtorad(pendulum_offset)));

	if (lerptimer > 0) {
		anchorx = leaves.x + lengthdir_x(amp, myangle);
		anchory = leaves.y + lengthdir_y(amp, myangle);
	} else {
		x = leaves.x + lengthdir_x(amp, myangle);
		y = leaves.y + lengthdir_y(amp, myangle);
	}
}

if (strength > 8)
	petal_index = 2;
else if (strength > 5)
	petal_index = 1;
else
	petal_index = 0;
