if (hit <= 0) {
	hit = 3;

	with (other.owner)
		do_hitstop(2);

	scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

	with (other)
		instance_destroy();

	hp -= rude_buster_damage;
	spawn_hit_petals(8, point_direction(other.x, other.y, x, y), 1);

	if (hp <= 0) {
		audio_stop_sound(snd_enemy_defeat_quick);
		snd_play(snd_enemy_defeat_quick);
		hit_other = other;
		event_user(11);
	} else {
		if (variant == 0) {
			orbit_speed_factor += 0.5;

			if (instance_exists(protected_enemy)) {
				kill_bullets();
				protected_enemy.protected = false;
			} else {
				kill_bullets();
			}

			state = 1;
			shake = 4;
			timer = 0;
			knocked_back = 1;
			h_knockback = other.image_xscale * 10.5;
			v_knockback = -14;
			hspeed = 0;
			vspeed = 0;
			alarm[2] = 8;
		} else {
			hspeed = 0;
			vspeed = 0;
			stun();
			shake = 4;
			orbit_speed_factor += 0.5;
		}

		with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
			sprite_index = spr_hit_vfx;
			image_speed = 1;
		}
	}
}
