if (instance_exists(obj_sunshadows) && obj_sunshadows.evening_mode) {
	if (instance_exists(obj_mainchara)) {
		with (obj_mainchara) {
			if (collision_point(x + (sprite_width / 2), bbox_bottom - 2, other.id, false, false))
				selfshadow_override = true;
		}
	}

	if (instance_exists(obj_caterpillarchara)) {
		with (obj_caterpillarchara) {
			if (collision_point(x + (sprite_width / 2), bbox_bottom, other.id, false, false))
				selfshadow_override = true;
		}
	}

	if (instance_exists(obj_actor)) {
		with (obj_actor) {
			if (collision_point(x + (sprite_width / 2), bbox_bottom, other.id, false, false))
				selfshadow_override = true;
		}
	}
}
