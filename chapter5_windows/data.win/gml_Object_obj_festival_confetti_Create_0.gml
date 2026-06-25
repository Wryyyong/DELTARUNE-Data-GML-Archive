confetti_amount = 40;
wind_direction = 305;
wind_speed = 25;
animation_length = 3;
surf_confetti = [-4, -4, -4, -4];
confetti_random = [];
timer = 0;
depth = 5100;

randomize_confetti = function() {
	for (var c = 0; c < confetti_amount; c++) {
		flip = (c % 2) * -1;
		confetti_random[c] = [choose(3548, 7782, 2488, 5910, 3779, 8090, 6697, 3165, 4912, 1814, 3287, 3890), irandom(2), random(18) * flip, random(18) * flip];
	}
};

randomize_confetti();

generate_confetti_surfaces = function() {
	for (var i = 0; i < animation_length; i++) {
		if (!surface_exists(surf_confetti[i])) {
			surf_confetti[i] = surface_create(320, 240);
			var _sqrt = sqrt(confetti_amount);
			var _xsep = 320 / _sqrt;
			var _ysep = 240 / _sqrt;
			surface_set_target(surf_confetti[i]);
			draw_clear_alpha(c_black, 0);

			for (j = 0; j < confetti_amount; j++) {
				var _xx = clamp((_xsep * (j % _sqrt)) + confetti_random[j][2], 0, 311);
				var _yy = clamp((_ysep * (j div _sqrt)) + ((j % _sqrt) * 10) + confetti_random[j][3], 0, 233);
				draw_sprite(confetti_random[j][0], confetti_random[j][1] + i, _xx, _yy);
			}

			surface_reset_target();
		}
	}
};
