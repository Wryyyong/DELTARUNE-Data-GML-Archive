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

with (back_marker)
	instance_destroy();
