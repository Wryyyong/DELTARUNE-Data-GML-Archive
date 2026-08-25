event_inherited();
scr_platswap_init();
flower = -4;
flower_rotate_speed = 0;

water = function(arg0) {
	if (flower != -4)
		flower_rotate_speed = min(flower_rotate_speed + 1, 10);

	on_water();
};

draw_reflection = function(arg0, arg1, arg2) {
	with (flower) {
		var xxx = x;
		var yyy = y;
		y = (y - arg1) + 300;
		image_index = (angle + 12.25 + 360) / 22.5;
		shader_set_uniform_f(arg2, (yyy - arg1) + (40 * image_yscale) + 80);
		var orb_blend = orb_col;
		var _dist = 9999;

		if (instance_exists(leaves)) {
			var _hitstop = 0;

			if (lerptimer > 0) {
				with (obj_plat_game)
					_hitstop = hitstop;
			}

			var ly = other.y - arg1;
			_dist = point_distance(leaves.x, ly, x, y);
			var distx = x - leaves.x;
			var disty = -(y - ly);
			var ang = 90 + leaves.image_angle;
			leaves.image_blend = image_blend;

			for (var i = 0; i < array_length(arc_increments); i++) {
				var t = arc_increments[i];
				var xs = image_xscale;

				if (_hitstop > 0)
					xs += (max(sin((-9.42477796076938 - (t * 4)) + (3 * ((7 - _hitstop) / 8))), 0) * (1 - (_hitstop / 12)));

				var ys = -xs;
				draw_sprite_ext(spr_plat_slashpusher_orb, 0, (leaves.x - arg0) + (stem_ease_x(t, 0, 1, 1) * distx), ly - (stem_ease_y(t, 0, 1, 1) * disty), xs, ys, 0, orb_blend, image_alpha);
			}

			with (leaves)
				draw_sprite_ext(sprite_index, image_index, x - arg0, y - arg1, image_xscale, -image_yscale, image_angle, image_blend, image_alpha);
		}

		if (closed_state == 1) {
			draw_self();
		} else {
			draw_sprite_ext(petal_sprite, petal_index, x - arg0, y, image_xscale, image_yscale, 0, image_blend, image_alpha);
			draw_self();
		}

		x = xxx;
		y = yyy;
	}
};
