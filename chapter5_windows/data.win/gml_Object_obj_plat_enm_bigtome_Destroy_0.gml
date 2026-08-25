if (!initialized)
	exit;

event_inherited();

if (hp <= 0) {
	if (instance_exists(protected_enemy)) {
		kill_bullets();
		protected_enemy.protected = false;
	} else {
		kill_bullets();
	}
}

if (hit) {
	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_enemy_book_simple;
		image_yscale = -2;
		image_speed = 1;
	}

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 2;
	}

	with (instance_create_depth(x, y, depth, obj_flowerdie))
		speed = 5;
}
