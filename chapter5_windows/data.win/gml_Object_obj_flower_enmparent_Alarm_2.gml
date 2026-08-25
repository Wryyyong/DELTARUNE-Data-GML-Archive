if (paused || custom_paused) {
	alarm[2] = 1;
	exit;
}

hspeed = h_knockback;
vspeed = v_knockback;
knocked_back = 2;

if (hp <= 0) {
	if (knockback_on_death) {
		var marker = instance_create_depth(x, y, depth, obj_flower_deathmarker);

		with (marker) {
			size = other.size;
			sprite_index = other.sprite_index;
			image_index = other.image_index;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
			image_speed = 0;
			hspeed = other.hspeed;
			vspeed = other.vspeed;
			deathflowercount = other.deathflowercount;
			spin = other.deathmarker_spin;
			alarm[3] = 4;
			alarm[4] = other.deathmarker_lifetime;
		}

		hit = 0;
		hp = 999;
	}

	instance_destroy();
}
