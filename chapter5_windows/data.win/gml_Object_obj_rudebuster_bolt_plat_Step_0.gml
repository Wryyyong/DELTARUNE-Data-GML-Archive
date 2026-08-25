if (image_alpha < 1)
	image_alpha += 0.25;
else
	image_alpha = 1;

if (instance_exists(obj_encounterbasic)) {
	image_alpha -= 0.5;

	if (image_alpha <= 0) {
		instance_destroy();
		exit;
	}
}

if (global.pause_plat) {
	if (_hspeed == -999) {
		_hspeed = hspeed;
		_vspeed = vspeed;
	}

	hspeed = 0;
	vspeed = 0;
	exit;
} else if (_hspeed != -999) {
	hspeed = _hspeed;
	vspeed = _vspeed;
	_hspeed = -999;
}

if (battlemode == 1) {
	targetx = global.monsterx[target.myself];
	targety = global.monstery[target.myself];
} else if (instance_exists(target)) {
	targetx = target.bbox_left + (0.5 * (target.bbox_right - target.bbox_left));
	targety = target.bbox_top + (0.5 * (target.bbox_bottom - target.bbox_top));

	if (!interim_target_reached) {
		targetx += interim_target_x;
		targety -= 60;

		if (i_ex(obj_dw_cliff_verticalwind)) {
			targetx -= (2 * interim_target_x);
			targety += 220;
		}
	}
} else {
	targetx = x + (hspeed * 2);
	targety = y + (vspeed * 2);
}

cx = targetx;
cy = targety;

if (t == 0) {
	direction = point_direction(x, y, cx, cy) - 20;
	speed = 24;
	friction = -1.5;

	if (can_hit_player) {
		speed = 4;
		friction = -0.5;
	}

	image_angle = direction;

	if (red == 1) {
		sprite_index = spr_rudebuster_beam_red;
		image_xscale = 2.5;
		image_yscale = 2.5;
	}
}

if (t >= 1 && explode == 0) {
	if (!instance_exists(target) && !scr_onscreen_tolerance(self, 120)) {
		instance_destroy();
		exit;
	}

	bolt_timer += 1;
	dir = point_direction(x, y, cx, cy);
	var angdif = angle_difference(dir, direction) / max(4 - ((bolt_timer / 60) * 4), 1);

	if (can_hit_player) {
		angdif /= 3;

		if (x > obj_plat_player.x)
			angdif *= 0.05;
	} else if (bolt_timer > 30 && abs(angdif) > 90) {
		x = cx;
		y = cy;
	}

	if (!can_hit_player || t < 40)
		direction += angdif;

	image_angle = direction;

	if (point_distance(x, y, cx, cy) <= 40) {
		if (interim_target_reached) {
			final_bolt = bolt_timer;
			visible = 0;
			explode = 1;

			with (instance_create(target.bbox_left + (0.5 * (target.bbox_right - target.bbox_left)), target.bbox_top + (0.5 * (target.bbox_bottom - target.bbox_top)), obj_plat_susieaxe_hbx)) {
				owner = other.owner;
				interim_target_x = other.interim_target_x;
				image_xscale = 0.5;
				image_yscale = 0.5;

				if (other.can_hit_player && place_meeting(x, y, obj_plat_player)) {
					var hs = sign(other.hspeed);

					with (obj_plat_player)
						get_hurt(6, hs * 6, -3, 50);
				}
			}
		} else {
			interim_target_reached = true;
		}

		if (!explodes) {
			snd_play(snd_rudebuster_hit);
			instance_destroy();
			exit;
		}

		t = 1;
	}
}

if (explode == 1) {
	if (t == 1) {
		bonus_anim = 0;

		with (target) {
			if (variable_instance_exists(id, "flash_hurt"))
				flash_hurt(16711935);
			else if (variable_instance_exists(id, "sprite_draw"))
				oflash(16711935);
			else
				__of = scr_oflash();
		}

		snd_play(snd_rudebuster_hit);

		for (i = 0; i < 4; i += 1) {
			burst[i] = scr_afterimage();
			burst[i].image_speed = 0.5;
			burst[i].x = cx;
			burst[i].y = cy;
			burst[i].image_angle = 45 + (i * 90);
			burst[i].direction = burst[i].image_angle;
			burst[i].speed = 25;

			if (bonus_anim == 1)
				burst[i].speed = 40;

			burst[i].depth = depth - 10;
		}

		for (i = 4; i < 8; i += 1) {
			burst[i] = scr_afterimage();
			burst[i].image_speed = 0.5;
			burst[i].x = cx;
			burst[i].y = cy;
			burst[i].image_angle = 45 + (i * 90);
			burst[i].direction = burst[i].image_angle;
			burst[i].speed = 25;

			if (bonus_anim == 1)
				burst[i].speed = 40;

			burst[i].depth = depth - 10;
		}
	}

	if (t >= 2) {
		for (i = 0; i < 4; i += 1) {
			with (burst[i]) {
				speed *= 0.75;
				image_xscale *= 0.8;
			}
		}

		for (i = 4; i < 8; i += 1) {
			with (burst[i]) {
				speed *= 0.8;
				image_xscale *= 0.8;
			}
		}
	}

	if (t >= 18)
		instance_destroy();
}

if (explode == 0) {
	aft[maxaft] = scr_afterimage();
	aft[maxaft].image_yscale = 1.8;
	aft[maxaft].image_angle = image_angle;
	aft[maxaft].image_index = 4;
	aft[maxaft].image_speed = 0.5;
	aft[maxaft].image_alpha = image_alpha - 0.2;
	maxaft += 1;
}

for (i = 0; i < maxaft; i += 1) {
	with (aft[i]) {
		image_yscale -= 0.1;

		if (image_yscale <= 0.1)
			instance_destroy();
	}

	if (explode == 1) {
		with (aft[i]) {
			image_alpha -= 0.07;
			image_yscale *= 0.9;

			if (image_yscale <= 0.1)
				instance_destroy();
		}
	}
}

a += 1;
t += 1;

if (can_hit_player && !scr_onscreen_tolerance(self, 100))
	instance_destroy();
