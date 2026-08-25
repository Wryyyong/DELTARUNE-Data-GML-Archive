event_inherited();
state = 0;
timer = 0;
hit = 0;
timer = 0;
hp = 3;
rude_buster_damage = 1;

if (variant == 1 || variant == 4 || variant == 3) {
	hp = 9;
	rude_buster_damage = 3;
}

if (variant == 2) {
	hp = 10;
	rude_buster_damage = 2;
}

coindrops = 10;
orbit_post_stun_speed_multiplier = 1;
stun_duration = 40;
circle_alpha = 0;
newest_bullet = -4;
spawntimer = 0;
orbiting_bullets_lerp = 0;
protected_enemy = -4;
bullet_target_x = 0;
bullet_target_y = 0;
movetimer = 0;
h_knockback = image_xscale * -8;
v_knockback = -6;
damage = 0;
kb_strength = 12;
spawn_effect = false;
knockback_on_death = false;
deathmarker_lifetime = 1;
image_speed = 0.25;
image_index = 0;
idealspeed = 3;
sinertimer = 0;
petal_color = 16711935;
orbiting_bullets = [];
orbit_radius = 120;
orbit_timer = 0;
orbit_timer_increment = 10;
orbit_oscillation_timer = 0;
orbit_correction_timer = 0;
windimmune = true;
nextletter = irandom_range(0, 25);

kill_bullets = function() {
	var i = array_length(orbiting_bullets) - 1;

	while (i >= 0) {
		with (orbiting_bullets[i]) {
			killed = true;
			timer = 0;
			damage = 0;
			scr_doom(self, (i * 4) + 1);
		}

		i--;
	}

	orbiting_bullets = [];
};

bullets_attack = function() {
	var i = array_length(orbiting_bullets) - 1;

	while (i >= 0) {
		with (orbiting_bullets[i]) {
			con = 2;
			timer = -10 * i;
		}

		i--;
	}

	orbiting_bullets = [];
};

get_hurt = function(arg0) {
	if (paused || custom_paused)
		exit;

	with (arg0) {
		if (!hit_check(other.id))
			exit;
	}

	if (hit <= 0 && arg0.is_player_hbx) {
		hit = 3;
		scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

		with (arg0)
			do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

		hp--;
		spawn_hit_petals(3, point_direction(arg0.x, arg0.y, x, y), 1);

		if (hp <= 0) {
			shake = 16;

			if (variant == 0)
				bullets_attack();
			else
				kill_bullets();

			h_knockback = arg0.image_xscale * 5.5;
			v_knockback = -10;
			hspeed = 0;
			vspeed = 0;
			alarm[2] = 8;
			alarm[3] = 4;
		} else {
			flash_hurt(255);

			if (variant == 0) {
				orbit_speed_factor += 0.5;

				if (instance_exists(protected_enemy)) {
					bullets_attack();
					protected_enemy.protected = false;
				} else {
					bullets_attack();
				}

				state = 1;
				timer = 0;
				knocked_back = 1;
				h_knockback = arg0.image_xscale * 10.5;
				v_knockback = -14;
				hspeed = 0;
				vspeed = 0;
				alarm[2] = 8;
			} else {
				if (variant == 1 || variant == 4) {
				}

				orbit_speed_factor += 0.16666666666666666;
			}

			shake = 4;

			with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
				sprite_index = spr_hit_vfx;
				image_speed = 1;
			}
		}
	}
};
