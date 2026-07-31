event_inherited();
t = 0;
depth = 2120;
entity_gravity = 1.25;
default_gravity = 1.25;
is_platform_mode = false;
platform_mode_target = -4;
platform_mode_offset = [0, 0];
platform_mode_timer = 0;

turn_into_platform = function(arg0, arg1, arg2) {
	is_platform_mode = 1;
	platform_valid = false;
	hspeed = 0;
	image_alpha = 0;
	gravity = entity_gravity;
	platform_mode_timer = 0;
	platform_mode_target = arg0;
	platform_mode_offset[0] = arg1;
	platform_mode_offset[1] = arg2;
	physics = false;
};

drop_off_platform_mode = function(arg0) {
	if (is_platform_mode || !scr_onscreen_tolerance(self, 120)) {
		is_platform_mode = 0;
		platform_valid = false;
		physics = true;
		entity_gravity = default_gravity;
		gravity = entity_gravity;

		if (arg0) {
			image_alpha = 0;
			scr_lerpvar("image_alpha", -1, 1, 30);
		}
	}
};

defaultdepth = depth;
highlighted = false;
back_marker = -4;
image_speed = 0.25;
platform_valid = false;
__splats = false;

ralsei_fall_down = function(arg0) {
	if (is_platform_mode < 3) {
		drop_off_platform_mode(true);
		exit;
	}

	force_animation(8099);
	__splats = arg0;
	custom_behaviour(function() {
		hspeed = 0;
		vspeed = 0;
		platform_valid = true;
	}, 15, function() {
		custom_behaviour(function() {
			platform_valid = true;
			var list = ds_list_create();
			instance_place_list(x, y, 81, list, false);

			for (var i = 0; i < ds_list_size(list); i++) {
				var w = ds_list_find_value(list, i);

				if ((w.winddirection % 180) != 90)
					motion_add(w.winddirection, w.strength * (abs(vspeed) / 15));
				else
					vspeed = max(-2, vspeed - 2);
			}

			ds_list_destroy(list);
			vspeed = min(vspeed + 0.5, 15);
		}, function() {
			return grounded;
		}, __splats ? function() {
			snd_play(snd_splat);
			force_animation(4440);
			custom_behaviour(function() {
				platform_valid = false;
				hspeed = 0;
				vspeed = 0;
			}, 60);
		} : function() {
			force_animation(1829);
			custom_behaviour(function() {
				platform_valid = true;
				hspeed = 0;
				vspeed = 0;
			}, -1);
		});
	});
};

image_alpha = 0;
platform = instance_create(-999, 0, obj_plat_movingplat);
platform.image_xscale = 2;
platform.movetype = -1;
platform.visible = false;
platform.image_yscale = 2;
platform_mode_target = -4;
platform_mode_offset = [0, 0];
platform_mode_timer = 0;
