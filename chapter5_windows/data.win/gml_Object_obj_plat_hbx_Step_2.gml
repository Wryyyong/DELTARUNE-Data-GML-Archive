if (global.pause_plat)
	exit;

if (instance_exists(owner)) {
	x = owner.x;
	y = owner.y;

	if (owner.object_index == obj_plat_player) {
		if (!owner.attacking)
			instance_destroy();

		if (owner.hitstop > 0)
			exit;
	}
}

var skip_ids = {};

if (!ds_exists(collision_list, ds_type_list))
	collision_list = ds_list_create();

if (instance_place_list(x, y, 280, collision_list, false) > 0) {
	var _playclang = false;
	var _playclash = false;
	scr_plat_hitstop_global(4);

	for (var i = 0; i < ds_list_size(collision_list); i++) {
		with (ds_list_find_value(collision_list, i)) {
			if (parry && !_playclash) {
				var _pitch = 0.8;

				with (obj_plat_player) {
					_pitch += (parry_chain * 0.1);
					parry_chain++;
					parry_timer = 30;
				}

				snd_play(snd_weaponpull, 1, _pitch);
				_playclash = true;
			} else if (!parry && !_playclang) {
				_playclang = true;
				snd_play(snd_metal_hit_strong, 1, 1.7);
			}

			other.invalidated = other.invalidated || !protects_single_enemy;

			if (instance_exists(protects_single_enemy))
				skip_ids[protects_single_enemy.id] = true;

			on_collide(other);
			var angle = point_direction(x, y, other.x, other.y);

			if (parry) {
				var _player_hbx = other.is_player_hbx;

				with (instance_create(lerp(x, obj_plat_player.x, 0.5), lerp(y, obj_plat_player.y, 0.5), obj_vfx_parry)) {
					image_angle = angle;

					if (_player_hbx)
						image_blend = c_aqua;
					else
						image_blend = c_fuchsia;
				}
			} else {
				with (instance_create(x, y, obj_animation)) {
					sprite_index = spr_sparks;
					image_speed = 1;
					image_blend = merge_color(c_yellow, c_white, 0.5);
					scr_darksize();
					image_angle = angle;
				}
			}
		}
	}

	ds_list_clear(collision_list);
}

if (!invalidated) {
	if (instance_place_list(x, y, 321, collision_list, false) > 0) {
		for (var i = 0; i < ds_list_size(collision_list); i++) {
			if (instance_exists(ds_list_find_value(collision_list, i))) {
				if (array_length(skip_ids) > ds_list_find_value(collision_list, i).id && array_get(skip_ids, ds_list_find_value(collision_list, i).id)) {
					lifetime = 0;
				} else {
					with (ds_list_find_value(collision_list, i))
						get_hurt(other);
				}
			}
		}

		ds_list_clear(collision_list);
	}
}

lifetime--;

if (lifetime <= 0 || invalidated)
	instance_destroy();
