if (hit) {
	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 2;
	}

	scr_flower_die(1);

	if (!generated)
		spawn_death_coins();
}

with (__spawner)
	instance_destroy();
