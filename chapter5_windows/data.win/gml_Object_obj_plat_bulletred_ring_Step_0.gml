if (!init) {
	init = true;
	original_damage = damage;
}

timer++;

if (idx >= 0)
	visible = 0;

if ((image_angle % 180) == 90) {
	if (collision_rectangle(bbox_left - 40, bbox_top + 26, bbox_right + 40, bbox_bottom - 26, obj_plat_playerheart, false, true))
		damage = 0;
	else
		damage = original_damage;
} else if (collision_rectangle(bbox_left + 26, bbox_top - 40, bbox_right - 26, bbox_bottom + 40, obj_plat_playerheart, false, true)) {
	damage = 0;
} else {
	damage = original_damage;
}

if (spawn_bullets) {
	if (y > (cameray() + cameraheight() + 20)) {
		instance_destroy();
		exit;
	}

	if (!global.pause_plat) {
		with (obj_plat_playerheart) {
			if (!hurt && !immune && owner.fallen_in_pit == 0 && !retreating && other.neutralized <= 0 && other.damage > 0 && visible) {
				with (other) {
					if ((bbox_top + 26) >= other.bbox_bottom && (bbox_top - 26) <= other.bbox_top) {
						other.owner.do_kb = false;

						if (other.owner.bullet_knockback || knockback)
							other.owner.do_kb = true;

						other.owner.hurt_type = 0;
						var dd = damage;

						with (other.owner)
							get_hurt(7, 0, -7, dd);
					}
				}
			}
		}
	}
}
