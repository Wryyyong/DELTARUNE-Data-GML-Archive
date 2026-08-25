event_inherited();

if (!instance_exists(obj_plat_player)) {
	scr_flower_despwn();
	exit;
}

if (global.pause_plat) {
	scr_pause_alarms();
	exit;
}

if (is_stunned)
	exit;

if (con == 3)
	depth = obj_plat_player.depth - 1;

if (hitstop > 0)
	exit;

contimer += 1;

if (con == 0 && contimer < 10) {
	with (obj_plat_enm_aqua_sword) {
		if (id == other.id || parried) {
			continue;
		} else if (con >= 3) {
			other.contimer += 8;
			break;
		}
	}
}

if (con == 0 && instance_number(obj_flower_respwn) > 0 && contimer > 10)
	contimer = 10;

if (con == 0) {
	aim_direction = point_direction(x, y, obj_plat_player.x, obj_plat_player.y);
	knife_angle = aim_direction + (sin(contimer / 6) * 4);

	if (contimer >= 15) {
		if (instance_number(obj_plat_enm_aqua_sword) > 1) {
			var _self = id;

			with (obj_plat_enm_aqua_sword) {
				if (id == _self)
					continue;
				else if (con == 0)
					contimer -= 10;
			}
		}

		if (contimer >= 15) {
			con = 1;
			contimer = 0;
		}
	}
} else if (con == 1) {
	if (contimer == 2) {
		snd_play(snd_wing);
		flash_hurt(16777215);
		direction = aim_direction;
		speed = -5;
		friction = 0.9;
	}

	if (contimer < 10)
		knife_angle = lerp(knife_angle, aim_direction + 90, 0.35);

	if (contimer == 12) {
		direction = aim_direction;
		speed = 27;
		friction = 0.9;

		with (protective_bullet)
			parry = true;

		attacking = true;
		knife_angle = aim_direction;
		knife_smear = true;
	}

	if (contimer == 13) {
		knife_smear = false;
		knife_angle -= 45;
		contact_damage = 60;
	}

	if (contimer > 13) {
		knife_angle -= max(0, 80 - (contimer * 2));

		if (place_meeting(x + hspeed, y, obj_plat_block))
			hspeed = 0;

		if (place_meeting(x, y + vspeed, obj_plat_block))
			vspeed = 0;
	}

	if (contimer >= 30)
		contact_damage = 0;

	if (speed > 2 && (contimer % 2) == 0)
		scr_afterimage_monochrome(16776960, true).image_alpha = 0.3;

	if (contimer == 50) {
		hit = 1;
		instance_destroy();
	}
} else if (con == 2) {
	instance_destroy();
} else if (con == 3) {
	contact_damage = 0;

	if (contimer == 1) {
		lose_sword();
		direction = 180 + aim_direction;
		speed = 18;
		knife_smear = false;
		knife_angle -= 45;
		friction = 2;
	} else if (contimer >= (parried ? 60 : 40) && !standby) {
		hit = 1;
		instance_destroy();
	}
}
