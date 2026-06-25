if (!instance_exists(obj_plat_player))
	exit;

if (!hurt && !immune && owner.fallen_in_pit == 0 && !retreating && other.neutralized <= 0 && other.damage > 0 && visible) {
	owner.do_kb = false;

	if (owner.bullet_knockback || other.knockback)
		owner.do_kb = true;

	owner.hurt_type = 0;
	var dd = other.damage;

	if (other.object_index == obj_plat_bulletred_shuriken3d)
		owner.fall_in_foreground = 1;

	with (owner)
		get_hurt(7, 0, -7, dd);

	if (other.neutralizable) {
		with (other)
			event_user(10);
	} else {
		with (other) {
			if (variable_instance_exists(id, "do_contact_kill"))
				do_contact_kill();
		}

		instance_destroy(other);
	}
}
