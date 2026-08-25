if (minigame_tag > 0) {
	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_hit_vfx;
		image_speed = 1;
	}

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 2;
	}

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		speed = 5;
		amount = 6;
	}

	visible = false;
}
