event_inherited();
image_speed = 0.2;
image_xscale = 2;
image_yscale = 2;
performs_culling_checks = true;
cull_buffer = 10;
init = 0;
timer = 0;
physics = 0;
wallcollision = 0;
placed_in_room = false;
draw_with_outline = false;
afterimage_struct = {
	image_index: image_index,
	image_alpha: 1,
	custom_data: 1
};
landlimit = 5;
collect_cooldown = 10;
homing_on_player = true;
homingtimer = 0;
windimmune = true;
is_pink = false;

make_pink = function() {
	is_pink = true;
	sprite_index = spr_coin_pink;
	paused_spr = sprite_index;
};

afterimage_particle_system = instance_create_depth(x, y, depth + 1, obj_custom_particle_system);
color = c_gray;

if (flag > 0) {
	var bust = scr_get_bitmask_value(global.flag[flag], flagbit, 1);

	if (ignore_flag_if_plot_greater > 0 && global.plot >= ignore_flag_if_plot_greater)
		bust = 0;

	if (bust)
		instance_destroy(self);
}

if (!appear_condition)
	instance_destroy();

collect = function(arg0) {
	var str = "F$";

	if (!instance_exists(arg0))
		arg0 = id;

	if (is_pink) {
		str = "P$";
		global.flag[1312] += 1;
		snd_stop(snd_pink_coin);
		snd_play(snd_pink_coin);
	} else {
		global.flag[1411] += coinvalue;
		var p = 1;

		with (obj_plat_player) {
			if (coinpitch < 1.3) {
				if (current_time < (last_coinsource + 500))
					coinpitch *= 1.059;
				else
					coinpitch = 1;
			}

			last_coinsource = current_time;
			p = coinpitch;
		}

		if (coinvalue > 1) {
			snd_stop(snd_flowery_coin_big);
			snd_play(snd_flowery_coin_big);
		} else {
			snd_stop(snd_flowery_coin);
			snd_play(snd_flowery_coin, 1, p - 0.3);
		}
	}

	var marker = -4;

	with (obj_textmarker) {
		if (variable_instance_exists(id, "value")) {
			if (variable_instance_exists(id, "is_pink") && other.is_pink) {
				marker = id;
				break;
			} else if (!other.is_pink) {
				marker = id;
				break;
			}
		}
	}

	if (marker == -4) {
		marker = instance_create_depth(x + 20, y + 20, 1500, obj_textmarker);
		marker.value = 0;
	}

	with (marker) {
		if (value > 0) {
			with (doom)
				instance_destroy();
		}

		x = arg0.x + (30 * arg0.image_xscale);
		startcamerax = camerax();
		y = arg0.y + 20;

		if (other.is_pink) {
			value += other.coinvalue;
			is_pink = true;
			font = global.damagefontpink;
		} else {
			value += other.coinvalue;
			font = global.damagefontgold;
		}

		mystring = "+" + string(value) + str;
		hscale = other.image_xscale * 0.5;
		follow_camera = arg0.object_index == obj_plat_player && arg0.dashing;
		vspeed = -4;
		friction = 0.25;
		outline = false;
		doom = scr_doom(id, 30);
	}

	spawn_fx();

	if (flag > 0)
		global.flag[flag] = scr_set_bitmask_value(global.flag[flag], flagbit, 1, 1);

	instance_destroy();
};

spawn_fx = function() {
	with (obj_plat_game) {
		if (instance_exists(coin_collection_particle_system) && is_struct(coin_collect_struct)) {
			coin_collection_particle_system.x = other.x;
			coin_collection_particle_system.y = other.y;
			coin_collect_struct.sprite_index = (other.coinvalue >= 5) ? spr_plat_coin_vfx_big : spr_plat_coin_vfx;
			coin_collect_struct.image_blend = other.is_pink ? c_fuchsia : c_white;
			coin_collect_struct.image_speed = 0.5;
			coin_collection_particle_system.emit(coin_collect_struct);
		}
	}
};
